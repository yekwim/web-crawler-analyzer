    const puppeteer = require('puppeteer');
const fs = require('fs').promises;
const path = require('path');
const { URL } = require('url');
const { EventEmitter } = require('events');
const { createHash } = require('crypto');

class AdvancedCrawler extends EventEmitter {
    constructor(options = {}) {
        super();
        this.config = {
            maxDepth: 3,
            maxPages: 50,
            timeout: 30000,
            concurrentPages: 2,
            retryAttempts: 2,
            userAgent: 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
            allowExternalDomains: false,
            allowSubdomains: true,
            maxExternalDepth: 1,
            maxExternalLinksPerDomain: 3,
            allowedDomains: [],
            blockedDomains: [],
            ...options
        };
        
        this.state = {
            activePages: 0,
            crawledCount: 0,
            visitedUrls: new Set(),
            failedUrls: new Set(),
            externalDomainCount: new Map()
        };
        
        this.resources = {
            js: new Map(),
            wasm: new Map()
        };
        
        this.browser = null;
        this.baseDir = null;
        this.sessionId = null;
        this.queue = null;
        this.pendingWasmRequests = new Map();
    }

    async init(targetUrl) {
        try {
            const parsedUrl = new URL(targetUrl);
            this.baseUrl = `${parsedUrl.protocol}//${parsedUrl.host}`;
            
            this.baseDir = await this.createOutputDir(targetUrl);
            this.sessionId = Date.now();
            
            this.browser = await puppeteer.launch({
                headless: false,
                args: [
                    '--no-sandbox',
                    '--disable-setuid-sandbox',
                    '--disable-dev-shm-usage',
                    '--disable-web-security',
                    '--ignore-certificate-errors',
                    '--disable-features=VizDisplayCompositor',
                    '--enable-logging=stderr',
                    '--log-level=1'
                ],
                executablePath: process.env.CHROMIUM_PATH
            });

            this.queue = new PriorityQueue({
                comparator: (a, b) => {
                    if (a.depth !== b.depth) return a.depth - b.depth;
                    return a.priority - b.priority;
                }
            });
            
            this.queue.push({ 
                url: targetUrl, 
                depth: 0, 
                priority: 1,
                referrer: null,
                isExternal: false
            });

            this.emit('initialized', { targetUrl, baseDir: this.baseDir });
            
        } catch (error) {
            this.emit('error', { stage: 'initialization', error });
            throw error;
        }
    }

    async createOutputDir(targetUrl) {
        const domain = new URL(targetUrl).hostname.replace(/[^a-zA-Z0-9]/g, '_');
        const timestamp = new Date().toISOString().replace(/[:.]/g, '-');
        const dirName = `crawl_${domain}_${timestamp}`;
        const baseDir = path.join(process.cwd(), 'crawl_output', dirName);
        
        const dirs = ['html', 'js', 'wasm', 'workers'];
        await Promise.all(dirs.map(dir => 
            fs.mkdir(path.join(baseDir, dir), { recursive: true })
        ));
        
        return baseDir;
    }

    async crawl() {
        try {
            const startTime = Date.now();
            this.emit('crawlStarted', { maxPages: this.config.maxPages });

            while (!this.queue.isEmpty() && this.state.crawledCount < this.config.maxPages) {
                if (this.state.activePages < this.config.concurrentPages) {
                    this.processNextPage();
                } else {
                    await this.sleep(100);
                }
                
                if (this.state.crawledCount % 10 === 0 && this.state.crawledCount > 0) {
                    this.emit('progress', {
                        crawled: this.state.crawledCount,
                        queued: this.queue.size(),
                        active: this.state.activePages
                    });
                }
            }

            while (this.state.activePages > 0) {
                await this.sleep(100);
            }

            const duration = Date.now() - startTime;
            await this.generateReport(duration);
            await this.cleanup();

            this.emit('crawlCompleted', {
                duration,
                pagesProcessed: this.state.crawledCount,
                resourcesFound: this.getTotalResourceCount()
            });

        } catch (error) {
            this.emit('error', { stage: 'crawling', error });
            throw error;
        }
    }

    async processNextPage() {
        if (this.queue.isEmpty()) return;
        
        const { url, depth, referrer, isExternal } = this.queue.pop();
        
        if (this.state.visitedUrls.has(url)) {
            return;
        }
        
        this.state.visitedUrls.add(url);
        this.state.activePages++;

        let page = null;
        try {
            page = await this.browser.newPage();
            await this.setupPage(page);
            await this.processPageWithRetry(page, url, depth, referrer, isExternal);
            
        } catch (error) {
            this.state.failedUrls.add(url);
            this.emit('pageError', { url, depth, isExternal, error: error.message });
        } finally {
            if (page) {
                await page.close().catch(() => {});
            }
            this.state.activePages--;
            this.state.crawledCount++;
        }
    }

    async setupPage(page) {
        page.setDefaultNavigationTimeout(this.config.timeout);
        page.setDefaultTimeout(this.config.timeout);
        
        await page.setUserAgent(this.config.userAgent);
        await page.setViewport({ width: 1920, height: 1080 });
        
        await this.injectWasmCapture(page);
        
        await page.setRequestInterception(true);
        page.on('request', this.handleRequest.bind(this));
        page.on('response', this.handleResponse.bind(this, page));
        
        const client = await page.target().createCDPSession();
        await this.setupCDPInterceptors(client);
    }

    async setupCDPInterceptors(client) {
        try {
            await client.send('Network.enable');
            await client.send('Runtime.enable');
            
            client.on('Network.requestWillBeSent', (event) => {
                const url = event.request.url;
                if (this.looksLikeWasmUrl(url)) {
                    this.pendingWasmRequests.set(event.requestId, {
                        url: url,
                        timestamp: Date.now()
                    });
                }
            });
            
            client.on('Network.responseReceived', async (event) => {
                const response = event.response;
                const url = response.url;
                
                const wasmRequest = this.pendingWasmRequests.get(event.requestId);
                
                if (this.isWasmResponse(response, url) || wasmRequest) {
                    try {
                        const body = await client.send('Network.getResponseBody', {
                            requestId: event.requestId
                        });
                        
                        let buffer;
                        if (body.base64Encoded) {
                            buffer = Buffer.from(body.body, 'base64');
                        } else {
                            buffer = Buffer.from(body.body, 'binary');
                        }
                        
                        await this.saveWasmFromNetwork(url, buffer);
                        this.pendingWasmRequests.delete(event.requestId);
                    } catch (error) {
                        // Silent fail for network errors
                    }
                }
            });
            
            client.on('Network.loadingFinished', (event) => {
                this.pendingWasmRequests.delete(event.requestId);
            });
            
            client.on('Network.loadingFailed', (event) => {
                this.pendingWasmRequests.delete(event.requestId);
            });
            
            await client.send('Runtime.addBinding', { name: 'captureWasm' });
            
            client.on('Runtime.bindingCalled', async (event) => {
                if (event.name === 'captureWasm') {
                    try {
                        const wasmData = JSON.parse(event.payload);
                        await this.saveDynamicWasm(wasmData);
                    } catch (error) {
                        // Silent fail for parse errors
                    }
                }
            });
            
        } catch (error) {
            // CDP setup can fail, continue without it
        }
    }

    handleRequest(request) {
        const url = request.url();
        const resourceType = request.resourceType();
        
        if (this.looksLikeWasmUrl(url)) {
            this.emit('wasmRequestDetected', { url });
        }
        
        const blockedTypes = ['font', 'media', 'image', 'stylesheet'];
        if (blockedTypes.includes(resourceType)) {
            request.abort();
            return;
        }
        
        request.continue();
    }

    async handleResponse(page, response) {
        const url = response.url();
        const contentType = response.headers()['content-type'] || '';
        
        try {
            if (this.isWasmResponse(response, url)) {
                await this.downloadWasmResource(url, response);
            } else if (this.isJavaScriptContent(contentType)) {
                await this.downloadJavaScriptResource(url, response);
            }
        } catch (error) {
            this.emit('resourceError', { url, error: error.message });
        }
    }

    async processPageWithRetry(page, url, depth, referrer, isExternal, attempt = 1) {
        try {
            const response = await page.goto(url, {
                waitUntil: 'domcontentloaded',
                timeout: this.config.timeout
            });

            if (!response || !response.ok()) {
                throw new Error(`HTTP ${response?.status() || 'UNKNOWN'}: ${response?.statusText() || 'Network Error'}`);
            }

            // Wait for initial resources
            await this.sleep(2000);

            const content = await page.content();
            await this.saveHtmlContent(url, content);

            // Enhanced WASM detection
            await this.performWasmDetection(page);

            // Additional wait for dynamic content
            await this.sleep(3000);

            const maxDepthForPage = isExternal ? this.config.maxExternalDepth : this.config.maxDepth;
            if (depth < maxDepthForPage) {
                await this.extractAndQueueLinks(page, url, depth, isExternal);
            }

            this.emit('pageProcessed', { url, depth, isExternal, size: content.length });

        } catch (error) {
            if (attempt < this.config.retryAttempts) {
                await this.sleep(1000 * attempt);
                return this.processPageWithRetry(page, url, depth, referrer, isExternal, attempt + 1);
            }
            throw error;
        }
    }

    async performWasmDetection(page) {
        try {
            await page.evaluate(() => {
                // Trigger potential WASM loading
                const events = ['load', 'DOMContentLoaded', 'click', 'focus'];
                events.forEach(eventType => {
                    document.dispatchEvent(new Event(eventType));
                });
                
                // Click buttons that might trigger WASM
                const clickableElements = document.querySelectorAll('button, [onclick], [role="button"]');
                Array.from(clickableElements).slice(0, 5).forEach(el => {
                    try {
                        el.click();
                    } catch (e) {
                        // Ignore click errors
                    }
                });
                
                // Check for Workers
                if (typeof Worker !== 'undefined') {
                    const scripts = Array.from(document.querySelectorAll('script'));
                    scripts.forEach(script => {
                        if (script.src && (
                            script.src.includes('worker') ||
                            script.src.includes('wasm') ||
                            script.src.includes('crypto')
                        )) {
                            console.log('Worker script detected:', script.src);
                        }
                    });
                }
            });
        } catch (error) {
            // Silent fail for evaluation errors
        }
    }

    async extractAndQueueLinks(page, currentUrl, depth, isCurrentExternal) {
        try {
            const links = await page.evaluate(() => {
                const anchors = Array.from(document.querySelectorAll('a[href]'));
                return anchors.slice(0, 50).map(a => ({
                    href: a.href,
                    text: a.textContent.trim().substring(0, 100)
                }));
            });

            for (const link of links) {
                try {
                    const absoluteUrl = new URL(link.href, currentUrl).href;
                    const parsedUrl = new URL(absoluteUrl);
                    const baseUrlParsed = new URL(this.baseUrl);
                    
                    const isLinkExternal = !this.isSameDomainOrSubdomain(parsedUrl, baseUrlParsed);
                    
                    if (isLinkExternal && isCurrentExternal) {
                        continue;
                    }
                    
                    if (isLinkExternal) {
                        const externalDomain = parsedUrl.hostname;
                        const currentCount = this.state.externalDomainCount.get(externalDomain) || 0;
                        if (currentCount >= this.config.maxExternalLinksPerDomain) {
                            continue;
                        }
                        this.state.externalDomainCount.set(externalDomain, currentCount + 1);
                    }
                    
                    if (this.isUrlAllowed(parsedUrl, isLinkExternal) &&
                        !this.state.visitedUrls.has(absoluteUrl) &&
                        !this.state.failedUrls.has(absoluteUrl)) {
                        
                        this.queue.push({
                            url: absoluteUrl,
                            depth: depth + 1,
                            priority: this.calculatePriority(link.text, isLinkExternal),
                            referrer: currentUrl,
                            isExternal: isLinkExternal
                        });
                    }
                } catch (urlError) {
                    // Ignore invalid URLs
                }
            }
        } catch (error) {
            // Silent fail for link extraction errors
        }
    }

    async injectWasmCapture(page) {
        await page.evaluateOnNewDocument(() => {
            function captureWasmBuffer(buffer, context = 'unknown') {
                try {
                    if (buffer instanceof ArrayBuffer || buffer instanceof Uint8Array) {
                        const uint8Array = buffer instanceof ArrayBuffer ? new Uint8Array(buffer) : buffer;
                        
                        if (uint8Array.length >= 4) {
                            const magic = String.fromCharCode(...uint8Array.slice(0, 4));
                            if (magic === '\0asm') {
                                window.captureWasm(JSON.stringify({
                                    buffer: Array.from(uint8Array),
                                    timestamp: Date.now(),
                                    url: window.location.href,
                                    context: context,
                                    size: uint8Array.length
                                }));
                            }
                        }
                    }
                } catch (e) {
                    // Silent fail
                }
            }

            if (typeof WebAssembly !== 'undefined') {
                const originalInstantiate = WebAssembly.instantiate;
                const originalInstantiateStreaming = WebAssembly.instantiateStreaming;
                const originalCompile = WebAssembly.compile;
                const originalCompileStreaming = WebAssembly.compileStreaming;

                WebAssembly.instantiate = async function(bufferSource, importObject) {
                    captureWasmBuffer(bufferSource, 'WebAssembly.instantiate');
                    return originalInstantiate.call(this, bufferSource, importObject);
                };

                WebAssembly.instantiateStreaming = async function(source, importObject) {
                    const result = await originalInstantiateStreaming.call(this, source, importObject);
                    if (source && typeof source.arrayBuffer === 'function') {
                        try {
                            const buffer = await source.clone().arrayBuffer();
                            captureWasmBuffer(buffer, 'WebAssembly.instantiateStreaming');
                        } catch (e) {
                            // Silent fail
                        }
                    }
                    return result;
                };

                WebAssembly.compile = async function(bufferSource) {
                    captureWasmBuffer(bufferSource, 'WebAssembly.compile');
                    return originalCompile.call(this, bufferSource);
                };

                WebAssembly.compileStreaming = async function(source) {
                    const result = await originalCompileStreaming.call(this, source);
                    if (source && typeof source.arrayBuffer === 'function') {
                        try {
                            const buffer = await source.clone().arrayBuffer();
                            captureWasmBuffer(buffer, 'WebAssembly.compileStreaming');
                        } catch (e) {
                            // Silent fail
                        }
                    }
                    return result;
                };
            }

            // Enhanced fetch interception
            const originalFetch = window.fetch;
            window.fetch = async function(...args) {
                const response = await originalFetch.apply(this, args);
                const url = args[0];
                
                if (typeof url === 'string') {
                    const urlLower = url.toLowerCase();
                    if (urlLower.endsWith('.wasm') || 
                        urlLower.includes('.wasm?') ||
                        urlLower.includes('/wasm/') ||
                        urlLower.includes('worker') ||
                        urlLower.includes('crypto') ||
                        urlLower.includes('mining')) {
                        
                        try {
                            const clonedResponse = response.clone();
                            const buffer = await clonedResponse.arrayBuffer();
                            captureWasmBuffer(buffer, 'fetch-' + url);
                        } catch (e) {
                            // Silent fail
                        }
                    }
                }
                
                return response;
            };

            // Worker interception
            const originalWorker = window.Worker;
            if (originalWorker) {
                window.Worker = function(scriptURL, options) {
                    console.log('Worker created:', scriptURL);
                    const worker = new originalWorker(scriptURL, options);
                    
                    // Try to intercept worker messages
                    const originalPostMessage = worker.postMessage;
                    worker.postMessage = function(message) {
                        if (message && typeof message === 'object' && message.type === 'wasm') {
                            console.log('WASM message to worker detected');
                        }
                        return originalPostMessage.call(this, message);
                    };
                    
                    return worker;
                };
            }
        });
    }

    looksLikeWasmUrl(url) {
        const urlLower = url.toLowerCase();
        return urlLower.endsWith('.wasm') ||
               urlLower.includes('.wasm?') ||
               urlLower.includes('/wasm/') ||
               urlLower.includes('wasm-') ||
               urlLower.includes('worker') ||
               urlLower.includes('crypto') ||
               urlLower.includes('mining') ||
               urlLower.includes('module');
    }

    isWasmResponse(response, url) {
        const contentType = (response.headers?.['content-type'] || '').toLowerCase();
        const mimeType = (response.mimeType || '').toLowerCase();
        const urlLower = url.toLowerCase();
        
        return [
            contentType.includes('application/wasm'),
            contentType.includes('application/octet-stream'),
            mimeType.includes('application/wasm'),
            mimeType.includes('application/octet-stream'),
            urlLower.endsWith('.wasm'),
            urlLower.includes('.wasm?'),
            urlLower.includes('/wasm/'),
            urlLower.includes('wasm-'),
            (urlLower.includes('worker') && contentType.includes('octet-stream')),
            (urlLower.includes('crypto') && contentType.includes('octet-stream')),
            (urlLower.includes('mining') && contentType.includes('octet-stream'))
        ].some(indicator => indicator);
    }

    isJavaScriptContent(contentType) {
        return contentType.includes('javascript') || 
               contentType.includes('application/json') ||
               contentType.includes('text/javascript') ||
               contentType.includes('application/x-javascript');
    }

    async saveWasmFromNetwork(url, buffer) {
        try {
            if (buffer.length >= 4) {
                const magicNumber = buffer.readUInt32LE(0);
                if (magicNumber !== 0x6d736100) {
                    return; // Not a valid WASM file
                }
            }
            
            const filename = this.generateFilename(url, 'wasm');
            const filePath = path.join(this.baseDir, 'wasm', filename);
            
            await fs.writeFile(filePath, buffer);
            
            this.resources.wasm.set(url, {
                path: filePath,
                size: buffer.length,
                timestamp: Date.now(),
                source: 'network'
            });

            this.emit('resourceSaved', { type: 'wasm', url, path: filePath });
        } catch (error) {
            // Silent fail for file system errors
        }
    }

    async downloadWasmResource(url, response) {
        try {
            const buffer = await response.buffer();
            
            if (buffer.length >= 4) {
                const magicNumber = buffer.readUInt32LE(0);
                if (magicNumber !== 0x6d736100) {
                    return; // Not a valid WASM file
                }
            }
            
            const filename = this.generateFilename(url, 'wasm');
            const filePath = path.join(this.baseDir, 'wasm', filename);
            
            await fs.writeFile(filePath, buffer);
            
            this.resources.wasm.set(url, {
                path: filePath,
                size: buffer.length,
                timestamp: Date.now(),
                source: 'response'
            });

            this.emit('resourceSaved', { type: 'wasm', url, path: filePath });
        } catch (error) {
            // Silent fail for download errors
        }
    }

    async downloadJavaScriptResource(url, response) {
        try {
            const content = await response.text();
            const filename = this.generateFilename(url, 'js');
            const filePath = path.join(this.baseDir, 'js', filename);
            
            await fs.writeFile(filePath, content, 'utf8');
            
            this.resources.js.set(url, {
                path: filePath,
                size: content.length,
                timestamp: Date.now()
            });

            this.emit('resourceSaved', { type: 'js', url, path: filePath });
        } catch (error) {
            // Silent fail for download errors
        }
    }

    async saveHtmlContent(url, content) {
        try {
            const filename = this.generateFilename(url, 'html');
            const filePath = path.join(this.baseDir, 'html', filename);
            
            await fs.writeFile(filePath, content, 'utf8');
            
            this.emit('htmlSaved', { url, path: filePath, size: content.length });
        } catch (error) {
            // Silent fail for file system errors
        }
    }

    async saveDynamicWasm(wasmData) {
        try {
            const { buffer, timestamp, url, context, size } = wasmData;
            const wasmBuffer = Buffer.from(buffer);
            
            if (wasmBuffer.length >= 4) {
                const magicNumber = wasmBuffer.readUInt32LE(0);
                if (magicNumber !== 0x6d736100) {
                    return; // Not valid WASM
                }
            }
            
            const hash = createHash('sha256').update(wasmBuffer).digest('hex');
            const contextSafe = (context || 'unknown').replace(/[^a-zA-Z0-9]/g, '_');
            const filename = `dynamic_${contextSafe}_${hash.substring(0, 16)}_${timestamp}.wasm`;
            const filePath = path.join(this.baseDir, 'wasm', filename);
            
            await fs.writeFile(filePath, wasmBuffer);
            
            this.resources.wasm.set(`dynamic:${hash}`, {
                path: filePath,
                size: wasmBuffer.length,
                timestamp,
                sourceUrl: url,
                context: context || 'unknown'
            });

            this.emit('resourceSaved', { 
                type: 'wasm', 
                url: `dynamic:${hash}`, 
                path: filePath 
            });
        } catch (error) {
            // Silent fail for dynamic WASM errors
        }
    }

    generateFilename(url, extension) {
        try {
            const parsedUrl = new URL(url);
            let filename = path.basename(parsedUrl.pathname);
            
            if (!filename || filename === '/') {
                filename = 'index';
            }
            
            filename = filename.replace(/\.[^.]*$/, '');
            filename = `${filename}_${Date.now()}.${extension}`;
            
            return filename.replace(/[^a-zA-Z0-9._-]/g, '_');
        } catch (error) {
            return `resource_${Date.now()}.${extension}`;
        }
    }

    isSameDomainOrSubdomain(parsedUrl, baseUrlParsed) {
        if (parsedUrl.hostname === baseUrlParsed.hostname) {
            return true;
        }
        
        if (this.config.allowSubdomains) {
            const baseDomain = baseUrlParsed.hostname.replace(/^www\./, '');
            const targetDomain = parsedUrl.hostname.replace(/^www\./, '');
            
            return targetDomain === baseDomain || 
                   targetDomain.endsWith('.' + baseDomain);
        }
        
        return false;
    }

    isUrlAllowed(parsedUrl, isExternal) {
        if (this.config.blockedDomains.includes(parsedUrl.hostname)) {
            return false;
        }
        
        if (this.config.allowedDomains.length > 0) {
            return this.config.allowedDomains.includes(parsedUrl.hostname);
        }
        
        if (isExternal) {
            return this.config.allowExternalDomains || this.config.maxExternalLinksPerDomain > 0;
        }
        
        return this.isSameDomainOrSubdomain(parsedUrl, new URL(this.baseUrl));
    }

    calculatePriority(linkText, isExternal) {
        const basePriority = isExternal ? 4 : 1;
        const text = linkText.toLowerCase();
        
        if (['home', 'main', 'index', 'product', 'service'].some(term => text.includes(term))) {
            return basePriority;
        }
        if (['contact', 'about', 'privacy', 'terms'].some(term => text.includes(term))) {
            return basePriority + 2;
        }
        return basePriority + 1;
    }

    async generateReport(duration) {
        const report = {
            sessionId: this.sessionId,
            timestamp: new Date().toISOString(),
            duration: `${(duration / 1000).toFixed(2)}s`,
            statistics: {
                pagesProcessed: this.state.crawledCount,
                pagesFailed: this.state.failedUrls.size,
                resources: {
                    wasm: this.resources.wasm.size,
                    js: this.resources.js.size
                }
            },
            failedUrls: Array.from(this.state.failedUrls),
            config: this.config
        };

        const reportPath = path.join(this.baseDir, 'crawl_report.json');
        await fs.writeFile(reportPath, JSON.stringify(report, null, 2));
    }

    getTotalResourceCount() {
        return this.resources.wasm.size + this.resources.js.size;
    }

    async cleanup() {
        try {
            if (this.browser) {
                await this.browser.close();
            }
        } catch (error) {
            // Silent fail for cleanup errors
        }
    }

    sleep(ms) {
        return new Promise(resolve => setTimeout(resolve, ms));
    }
}

class PriorityQueue {
    constructor({ comparator }) {
        this.heap = [];
        this.comparator = comparator;
    }
    
    push(item) {
        this.heap.push(item);
        this._bubbleUp(this.heap.length - 1);
    }
    
    pop() {
        if (this.heap.length === 0) return undefined;
        if (this.heap.length === 1) return this.heap.pop();
        
        const root = this.heap[0];
        this.heap[0] = this.heap.pop();
        this._bubbleDown(0);
        return root;
    }
    
    isEmpty() {
        return this.heap.length === 0;
    }
    
    size() {
        return this.heap.length;
    }
    
    _bubbleUp(index) {
        while (index > 0) {
            const parentIndex = Math.floor((index - 1) / 2);
            if (this.comparator(this.heap[index], this.heap[parentIndex]) >= 0) break;
            
            [this.heap[index], this.heap[parentIndex]] = [this.heap[parentIndex], this.heap[index]];
            index = parentIndex;
        }
    }
    
    _bubbleDown(index) {
        while (true) {
            const leftChild = 2 * index + 1;
            const rightChild = 2 * index + 2;
            let smallest = index;
            
            if (leftChild < this.heap.length && 
                this.comparator(this.heap[leftChild], this.heap[smallest]) < 0) {
                smallest = leftChild;
            }
            
            if (rightChild < this.heap.length && 
                this.comparator(this.heap[rightChild], this.heap[smallest]) < 0) {
                smallest = rightChild;
            }
            
            if (smallest === index) break;
            
            [this.heap[index], this.heap[smallest]] = [this.heap[smallest], this.heap[index]];
            index = smallest;
        }
    }
}

async function main() {
    const targetUrl = process.argv[2];
    
    if (!targetUrl) {
        console.error('Usage: node crawler.js <URL>');
        console.error('');
        console.error('Options:');
        console.error('  --external              Allow external domains');
        console.error('  --external-limit=N      Max N links per external domain (default: 3)');
        console.error('  --no-subs               Do not allow subdomains');
        console.error('  --allow=dom1,dom2       Allow specific domains');
        console.error('  --block=dom1,dom2       Block specific domains');
        console.error('  --pages=N               Maximum pages (default: 50)');
        console.error('  --depth=N               Maximum depth (default: 3)');
        console.error('  --concurrent=N          Concurrent pages (default: 2)');
        console.error('');
        console.error('Examples:');
        console.error('  node crawler.js https://webdollar.io');
        console.error('  node crawler.js https://example.com --pages=100 --depth=2');
        console.error('  node crawler.js https://example.com --external-limit=5');
        process.exit(1);
    }

    const args = process.argv.slice(3);
    const config = {
        maxDepth: 3,
        maxPages: 50,
        concurrentPages: 2,
        allowExternalDomains: args.includes('--external'),
        allowSubdomains: !args.includes('--no-subs'),
        maxExternalDepth: 1,
        maxExternalLinksPerDomain: 3,
        allowedDomains: [],
        blockedDomains: []
    };

    // Parse command line arguments
    const parseArg = (prefix, defaultValue) => {
        const arg = args.find(arg => arg.startsWith(prefix));
        return arg ? parseInt(arg.split('=')[1]) || defaultValue : defaultValue;
    };

    const parseListArg = (prefix) => {
        const arg = args.find(arg => arg.startsWith(prefix));
        return arg ? arg.split('=')[1].split(',') : [];
    };

    config.maxPages = parseArg('--pages=', 50);
    config.maxDepth = parseArg('--depth=', 3);
    config.concurrentPages = parseArg('--concurrent=', 2);
    config.maxExternalLinksPerDomain = parseArg('--external-limit=', 3);
    config.allowedDomains = parseListArg('--allow=');
    config.blockedDomains = parseListArg('--block=');

    console.log('Advanced Web Crawler');
    console.log('===================');
    console.log(`Target: ${targetUrl}`);
    console.log(`Pages: ${config.maxPages}, Depth: ${config.maxDepth}, Concurrent: ${config.concurrentPages}`);
    console.log('');

    const crawler = new AdvancedCrawler(config);

    crawler.on('initialized', ({ targetUrl, baseDir }) => {
        console.log(`Initialized for: ${targetUrl}`);
        console.log(`Output directory: ${baseDir}`);
        console.log('');
    });

    crawler.on('progress', ({ crawled, queued, active }) => {
        console.log(`Progress: ${crawled} processed, ${queued} queued, ${active} active`);
    });

    crawler.on('pageProcessed', ({ url, depth, isExternal, size }) => {
        const type = isExternal ? 'EXT' : 'INT';
        const shortUrl = url.length > 80 ? url.substring(0, 77) + '...' : url;
        console.log(`[${type}] ${shortUrl} (depth: ${depth}, size: ${Math.round(size/1024)}KB)`);
    });

    crawler.on('resourceSaved', ({ type, url, path }) => {
        const filename = path.split('/').pop();
        if (type === 'wasm') {
            console.log(`  WASM saved: ${filename}`);
        }
    });

    crawler.on('wasmRequestDetected', ({ url }) => {
        console.log(`  WASM request detected: ${url}`);
    });

    crawler.on('pageError', ({ url, error }) => {
        const shortUrl = url.length > 60 ? url.substring(0, 57) + '...' : url;
        console.error(`Error: ${shortUrl} - ${error}`);
    });

    crawler.on('crawlCompleted', ({ duration, pagesProcessed, resourcesFound }) => {
        console.log('');
        console.log('Crawling Completed');
        console.log('==================');
        console.log(`Duration: ${duration}`);
        console.log(`Pages processed: ${pagesProcessed}`);
        console.log(`Resources found: ${resourcesFound}`);
        
        const wasmCount = crawler.resources.wasm.size;
        const jsCount = crawler.resources.js.size;
        
        console.log(`  WASM files: ${wasmCount}`);
        console.log(`  JS files: ${jsCount}`);
        
        if (wasmCount > 0) {
            console.log('');
            console.log('WASM files found:');
            for (const [url, info] of crawler.resources.wasm.entries()) {
                const filename = info.path.split('/').pop();
                const source = info.source || 'unknown';
                const context = info.context || '';
                console.log(`  ${filename} (${info.size} bytes, ${source}${context ? ', ' + context : ''})`);
            }
        } else {
            console.log('');
            console.log('No WASM files found.');
            console.log('Possible reasons:');
            console.log('  - Site does not use WebAssembly');
            console.log('  - WASM is loaded via Worker threads');
            console.log('  - Dynamic loading is too complex');
            console.log('  - Anti-detection measures are active');
        }
    });

    crawler.on('error', ({ stage, error }) => {
        console.error(`Error in ${stage}:`, error.message);
    });

    try {
        await crawler.init(targetUrl);
        await crawler.crawl();
    } catch (error) {
        console.error('Fatal error:', error.message);
        process.exit(1);
    }
}

if (require.main === module) {
    main().catch(error => {
        console.error('Unhandled error:', error);
        process.exit(1);
    });
}

module.exports = { AdvancedCrawler, PriorityQueue };
//Versão 39