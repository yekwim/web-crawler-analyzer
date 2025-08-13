const puppeteer = require('puppeteer');
const fs = require('fs').promises;
const path = require('path');
const { URL } = require('url');
const { EventEmitter } = require('events');
const { createHash } = require('crypto');
const stream = require('stream');
const { promisify } = require('util');

class AdvancedCrawler extends EventEmitter {
    constructor(options = {}) {
        super();
        this.config = {
            maxDepth: 3,
            maxPages: 15,
            timeout: 45000,
            concurrentPages: 3, // Reduzido para melhor controle
            retryAttempts: 2,
            respectRobotsTxt: true,
            userAgent: 'AdvancedCrawler/1.0',
            // Configurações de domínio
            allowExternalDomains: false,        // Permitir domínios externos
            allowSubdomains: true,              // Permitir subdomínios
            allowedDomains: [],                 // Lista de domínios permitidos
            blockedDomains: [],                 // Lista de domínios bloqueados
            maxExternalDepth: 1,                // Profundidade máxima para externos (1 = apenas 1 hop)
            maxExternalLinksPerDomain: 3,       // Máximo de links externos por domínio
            ...options
        };
        
        this.state = {
            activePages: 0,
            crawledCount: 0,
            visitedUrls: new Set(),
            failedUrls: new Set(),
            externalDomainCount: new Map()      // Contador de links por domínio externo
        };
        
        this.resources = {
            js: new Map(),
            wasm: new Map()
        };
        
        this.browser = null;
        this.baseDir = null;
        this.sessionId = null;
        this.queue = null;
        this.dumpWasmModule = options.dumpWasmModule || false;
        this.dumpPath = options.dumpPath || null;
    }

    async init(targetUrl) {
        try {
            // Validar URL
            const parsedUrl = new URL(targetUrl);
            this.baseUrl = `${parsedUrl.protocol}//${parsedUrl.host}`;
            
            // Criar diretórios de saída
            this.baseDir = await this.createOutputDir(targetUrl);
            this.sessionId = Date.now();
            
            // Inicializar browser com configurações otimizadas
            this.browser = await puppeteer.launch({
                headless: false,
                args: [
                    '--no-sandbox',
                    '--disable-setuid-sandbox',
                    '--disable-dev-shm-usage',
                    '--disable-web-security',
                    '--disable-features=VizDisplayCompositor',
                    '--memory-pressure-off',
                    '--ignore-certificate-errors',
                ],
                executablePath: process.env.CHROMIUM_PATH
            });

            // Abrir uma nova página e navegar para o endereço
            const page = await this.browser.newPage();
            await this.setupPage(page);
            await page.goto(targetUrl, { waitUntil: 'networkidle2' });

            // Dump WASM se flag ativada
            if (this.dumpWasmModule) {
                // Aguarde carregamento de recursos
                await this.sleep(4500);
                // Salve todos os módulos WASM encontrados até aqui
                for (const [url, wasmInfo] of this.resources.wasm.entries()) {
                    const destDir = this.dumpPath || path.join(this.baseDir, 'wasm');
                    const destPath = path.join(destDir, path.basename(wasmInfo.path));
                    await fs.mkdir(destDir, { recursive: true });
                    await fs.copyFile(wasmInfo.path, destPath);
                    console.log(`WASM dump: ${destPath}`);
                }
            }

            // Inicializar fila com prioridade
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
        const dirName = `_${domain}_${timestamp}`;
        const baseDir = path.join(process.cwd(), 'crawl_output', dirName);
        
        // Criar estrutura de diretórios
        const dirs = ['html', 'js', 'wasm'];
        await Promise.all(dirs.map(dir => 
            fs.mkdir(path.join(baseDir, dir), { recursive: true })
        ));
        
        return baseDir;
    }

    async crawl() {
        try {
            const startTime = Date.now();
            this.emit('crawlStarted', { maxPages: this.config.maxPages });

            while (!this.queue.isEmpty() && 
                   this.state.crawledCount < this.config.maxPages) {
                
                if (this.state.activePages < this.config.concurrentPages) {
                    this.processNextPage();
                } else {
                    await this.sleep(100); // Menor intervalo de espera
                }
                
                // Log de progresso a cada 10 páginas
                if (this.state.crawledCount % 10 === 0 && this.state.crawledCount > 0) {
                    this.emit('progress', {
                        crawled: this.state.crawledCount,
                        queued: this.queue.size(),
                        active: this.state.activePages
                    });
                }
            }

            // Aguardar conclusão de todas as páginas ativas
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
        
        // Verificar se já foi visitada
        if (this.state.visitedUrls.has(url)) {
            return;
        }
        
        this.state.activePages++;
        this.state.visitedUrls.add(url);

        let page = null;
        try {
            page = await this.browser.newPage();
            
            // Configurar página
            await this.setupPage(page);
            
            // Processar página com retry
            await this.processPageWithRetry(page, url, depth, referrer, isExternal);
            
        } catch (error) {
            this.state.failedUrls.add(url);
            this.emit('pageError', { url, depth, isExternal, error: error.message });
        } finally {
            if (page) {
                await page.close().catch(() => {}); // Ignorar erros de fechamento
            }
            this.state.activePages--;
            this.state.crawledCount++;
        }
    }

    async setupPage(page) {
        // Configurar timeouts
        page.setDefaultNavigationTimeout(this.config.timeout);
        page.setDefaultTimeout(this.config.timeout);
        
        // Configurar User Agent
        await page.setUserAgent(this.config.userAgent);
        
        // Configurar viewport
        await page.setViewport({ width: 1920, height: 1080 });
        
        // Interceptar requests
        await page.setRequestInterception(true);
        page.on('request', this.handleRequest.bind(this));
        page.on('response', this.handleResponse.bind(this, page));
        
        // Configurar CDP session para recursos avançados
        const client = await page.target().createCDPSession();
        await this.setupCDPInterceptors(client);
    }

    async setupCDPInterceptors(client) {
        await client.send('Network.enable');
        await client.send('Runtime.enable');
        await client.send('Page.enable');
        
        // Interceptar todas as responses de rede
        client.on('Network.responseReceived', async (event) => {
            const response = event.response;
            const url = response.url;
            const contentType = response.headers['content-type'] || '';
            const mimeType = response.mimeType || '';
            
            // Detectar WASM por múltiplos critérios
            if (this.isWasmResponse(response, url)) {
                console.log(`WASM detectado: ${url}`);
                try {
                    const body = await client.send('Network.getResponseBody', {
                        requestId: event.requestId
                    });
                    
                    if (body.base64Encoded) {
                        const buffer = Buffer.from(body.body, 'base64');
                        await this.saveWasmFromNetwork(url, buffer);
                    } else {
                        const buffer = Buffer.from(body.body, 'utf8');
                        await this.saveWasmFromNetwork(url, buffer);
                    }
                } catch (error) {
                    console.warn(`Erro ao capturar WASM ${url}:`, error.message);
                }
            }
        });
        
        // Interceptar WebAssembly dinâmico
        await client.send('Runtime.addBinding', { name: 'captureWasm' });
        
        client.on('Runtime.bindingCalled', async (event) => {
            if (event.name === 'captureWasm') {
                await this.saveDynamicWasm(JSON.parse(event.payload));
            }
        });
    }

    handleRequest(request) {
        const url = request.url();
        const resourceType = request.resourceType();
        
        // Bloquear recursos desnecessários para melhor performance
        const blockedTypes = ['font', 'media', 'image', 'stylesheet'];
        if (blockedTypes.includes(resourceType)) {
            request.abort();
            return;
        }
        
        // Continuar com o request
        request.continue();
    }

    async handleResponse(page, response) {
        const url = response.url();
        const contentType = response.headers()['content-type'] || '';
        
        try {
            if (this.isWasmResponse(response._response || response, url)) {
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
            // Navegar para a página
            const response = await page.goto(url, {
                waitUntil: 'domcontentloaded',
                timeout: 60000 // 60 segundos
            });

            if (!response.ok()) {
                throw new Error(`HTTP ${response.status()}: ${response.statusText()}`);
            }

            // Aguardar JavaScript carregar e executar
            await this.sleep(6000); // Aumentado para dar tempo ao WASM carregar

            // Capturar conteúdo HTML
            const content = await page.content();
            await this.saveHtmlContent(url, content);

            // Tentar forçar execução de WASM se detectado
            await this.triggerWasmExecution(page);

            // Extrair e enfileirar links se não atingiu profundidade máxima
            const maxDepthForPage = isExternal ? this.config.maxExternalDepth : this.config.maxDepth;
            if (depth < maxDepthForPage) {
                await this.extractAndQueueLinks(page, url, depth, isExternal);
            }

            this.emit('pageProcessed', { url, depth, isExternal, size: content.length });

        } catch (error) {
            if (attempt < this.config.retryAttempts) {
                await this.sleep(1000 * attempt); // Backoff exponencial
                return this.processPageWithRetry(page, url, depth, referrer, isExternal, attempt + 1);
            }
            throw error;
        }
    }

    async triggerWasmExecution(page) {
        try {
            // Tentar detectar e executar código que pode carregar WASM
            await page.evaluate(() => {
                // Procurar por workers que podem carregar WASM
                if (typeof Worker !== 'undefined') {
                    console.log('Verificando Workers existentes...');
                }
                
                // Procurar por variáveis globais relacionadas a WASM
                const wasmVariables = Object.keys(window).filter(key => 
                    key.toLowerCase().includes('wasm') ||
                    key.toLowerCase().includes('worker') ||
                    key.toLowerCase().includes('crypto') ||
                    key.toLowerCase().includes('mining')
                );
                
                if (wasmVariables.length > 0) {
                    console.log('Variáveis WASM encontradas:', wasmVariables);
                }
                
                // Tentar disparar eventos que podem carregar WASM
                const events = ['load', 'DOMContentLoaded', 'click', 'mousedown'];
                events.forEach(eventType => {
                    document.dispatchEvent(new Event(eventType));
                });
                
                return wasmVariables;
            });
            
            // Aguardar um pouco mais para WASM carregar
            await this.sleep(2000);
            
        } catch (error) {
            console.warn('Erro ao tentar disparar execução WASM:', error.message);
        }
    }

    async extractAndQueueLinks(page, currentUrl, depth, isCurrentExternal) {
        try {
            const links = await page.evaluate(() => {
                const anchors = Array.from(document.querySelectorAll('a[href]'));
                return anchors.map(a => ({
                    href: a.href,
                    text: a.textContent.trim().substring(0, 100)
                }));
            });

            for (const link of links) {
                try {
                    const absoluteUrl = new URL(link.href, currentUrl).href;
                    const parsedUrl = new URL(absoluteUrl);
                    const baseUrlParsed = new URL(this.baseUrl);
                    
                    // Determinar se o link é externo
                    const isLinkExternal = !this.isSameDomainOrSubdomain(parsedUrl, baseUrlParsed);
                    
                    // Verificar limites para links externos
                    if (isLinkExternal) {
                        // Se já estamos em página externa, não seguir mais links externos
                        if (isCurrentExternal) {
                            continue;
                        }
                        
                        // Verificar limite de links por domínio externo
                        const externalDomain = parsedUrl.hostname;
                        const currentCount = this.state.externalDomainCount.get(externalDomain) || 0;
                        if (currentCount >= this.config.maxExternalLinksPerDomain) {
                            continue; // Limite atingido para este domínio
                        }
                    }
                    
                    // Verificar se a URL é permitida
                    if (this.isUrlAllowed(parsedUrl, isLinkExternal) &&
                        !this.state.visitedUrls.has(absoluteUrl) &&
                        !this.state.failedUrls.has(absoluteUrl)) {
                        
                        // Incrementar contador para domínios externos
                        if (isLinkExternal) {
                            const externalDomain = parsedUrl.hostname;
                            this.state.externalDomainCount.set(
                                externalDomain, 
                                (this.state.externalDomainCount.get(externalDomain) || 0) + 1
                            );
                        }
                        
                        this.queue.push({
                            url: absoluteUrl,
                            depth: depth + 1,
                            priority: this.calculatePriority(link.text, isLinkExternal),
                            referrer: currentUrl,
                            isExternal: isLinkExternal
                        });
                        
                        if (isLinkExternal) {
                            this.emit('externalLinkQueued', {
                                url: absoluteUrl,
                                domain: parsedUrl.hostname,
                                count: this.state.externalDomainCount.get(parsedUrl.hostname)
                            });
                        }
                    }
                } catch (urlError) {
                    // Ignorar URLs inválidas
                }
            }
        } catch (error) {
            this.emit('linkExtractionError', { url: currentUrl, error: error.message });
        }
    }

    isSameDomainOrSubdomain(parsedUrl, baseUrlParsed) {
        // Mesmo domínio exato
        if (parsedUrl.hostname === baseUrlParsed.hostname) {
            return true;
        }
        
        // Verificar subdomínios se permitido
        if (this.config.allowSubdomains) {
            const baseDomain = baseUrlParsed.hostname.replace(/^www\./, '');
            const targetDomain = parsedUrl.hostname.replace(/^www\./, '');
            
            // Permitir subdomínios do domínio base
            return targetDomain === baseDomain || 
                   targetDomain.endsWith('.' + baseDomain);
        }
        
        return false;
    }

    isUrlAllowed(parsedUrl, isExternal) {
        const baseUrlParsed = new URL(this.baseUrl);
        
        // Verificar domínios bloqueados
        if (this.config.blockedDomains.includes(parsedUrl.hostname)) {
            return false;
        }
        
        // Se tem lista de domínios permitidos, verificar
        if (this.config.allowedDomains.length > 0) {
            return this.config.allowedDomains.includes(parsedUrl.hostname);
        }
        
        // Se é link externo
        if (isExternal) {
            // Para links externos, sempre permitir (limitação é feita por contador)
            return this.config.allowExternalDomains || this.config.maxExternalLinksPerDomain > 0;
        }
        
        // Para links internos, verificar domínio/subdomínio
        return this.isSameDomainOrSubdomain(parsedUrl, baseUrlParsed);
    }

    calculatePriority(linkText, isExternal) {
        // Links externos têm prioridade menor (processados depois)
        const basePriority = isExternal ? 4 : 1;
        
        // Priorizar links importantes
        const highPriorityTerms = ['home', 'main', 'index', 'product', 'service'];
        const lowPriorityTerms = ['contact', 'about', 'privacy', 'terms'];
        
        const text = linkText.toLowerCase();
        
        if (highPriorityTerms.some(term => text.includes(term))) return basePriority;
        if (lowPriorityTerms.some(term => text.includes(term))) return basePriority + 2;
        return basePriority + 1; // Prioridade média
    }

    async injectWasmCapture(page) {
        await page.evaluateOnNewDocument(() => {
            // Função para capturar buffer WASM
            function captureWasmBuffer(buffer, context = 'unknown') {
                try {
                    if (buffer instanceof ArrayBuffer || buffer instanceof Uint8Array) {
                        const uint8Array = buffer instanceof ArrayBuffer ? new Uint8Array(buffer) : buffer;
                        
                        // Verificar magic number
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
                                console.log(`WASM capturado (${context}):`, uint8Array.length, 'bytes');
                            }
                        }
                    }
                } catch (e) {
                    console.warn('Erro na captura WASM:', e);
                }
            }

            // Interceptar WebAssembly.instantiate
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
                    console.log('🌊 WebAssembly.instantiateStreaming detectado');
                    const result = await originalInstantiateStreaming.call(this, source, importObject);
                    // Tentar capturar do response se possível
                    if (source && source.arrayBuffer) {
                        try {
                            const buffer = await source.clone().arrayBuffer();
                            captureWasmBuffer(buffer, 'WebAssembly.instantiateStreaming');
                        } catch (e) {
                            console.warn('Não foi possível capturar buffer do streaming:', e);
                        }
                    }
                    return result;
                };

                WebAssembly.compile = async function(bufferSource) {
                    captureWasmBuffer(bufferSource, 'WebAssembly.compile');
                    return originalCompile.call(this, bufferSource);
                };

                WebAssembly.compileStreaming = async function(source) {
                    console.log('🌊 WebAssembly.compileStreaming detectado');
                    const result = await originalCompileStreaming.call(this, source);
                    if (source && source.arrayBuffer) {
                        try {
                            const buffer = await source.clone().arrayBuffer();
                            captureWasmBuffer(buffer, 'WebAssembly.compileStreaming');
                        } catch (e) {
                            console.warn('Não foi possível capturar buffer do compile streaming:', e);
                        }
                    }
                    return result;
                };
            }

            // Interceptar fetch para capturar .wasm
            const originalFetch = window.fetch;
            window.fetch = async function(...args) {
                const response = await originalFetch.apply(this, args);
                const url = args[0];
                
                if (typeof url === 'string' && (
                    url.endsWith('.wasm') || 
                    url.includes('.wasm?') ||
                    url.includes('/wasm/') ||
                    url.includes('wasm-')
                )) {
                    console.log('Fetch WASM detectado:', url);
                    try {
                        const clonedResponse = response.clone();
                        const buffer = await clonedResponse.arrayBuffer();
                        captureWasmBuffer(buffer, 'fetch-' + url);
                    } catch (e) {
                        console.warn('Erro ao capturar WASM via fetch:', e);
                    }
                }
                
                return response;
            };

            // Interceptar XMLHttpRequest
            const originalXHROpen = XMLHttpRequest.prototype.open;
            const originalXHRSend = XMLHttpRequest.prototype.send;
            
            XMLHttpRequest.prototype.open = function(method, url, ...args) {
                this._wasmUrl = url;
                return originalXHROpen.call(this, method, url, ...args);
            };
            
            XMLHttpRequest.prototype.send = function(...args) {
                if (this._wasmUrl && (
                    this._wasmUrl.endsWith('.wasm') || 
                    this._wasmUrl.includes('.wasm?') ||
                    this._wasmUrl.includes('/wasm/')
                )) {
                    console.log('XHR WASM detectado:', this._wasmUrl);
                    
                    this.addEventListener('load', () => {
                        if (this.response && this.responseType === 'arraybuffer') {
                            captureWasmBuffer(this.response, 'xhr-' + this._wasmUrl);
                        }
                    });
                }
                return originalXHRSend.apply(this, args);
            };

            console.log('Interceptadores WASM instalados');
        });
    }

    // Métodos auxiliares para detecção de content-type
    isWasmResponse(response, url) {
        const contentType = (response.headers['content-type'] || '').toLowerCase();
        const mimeType = (response.mimeType || '').toLowerCase();
        const urlLower = url.toLowerCase();
        
        // Verificações múltiplas para WASM
        const wasmIndicators = [
            // Content-Type
            contentType.includes('application/wasm'),
            contentType.includes('application/octet-stream'),
            contentType.includes('binary/octet-stream'),
            // MIME Type
            mimeType.includes('application/wasm'),
            mimeType.includes('application/octet-stream'),
            // URL patterns
            urlLower.endsWith('.wasm'),
            urlLower.includes('.wasm?'),
            urlLower.includes('/wasm/'),
            urlLower.includes('wasm-'),
            // Específico para WebDollar e similares
            urlLower.includes('worker') && contentType.includes('octet-stream'),
            urlLower.includes('crypto') && contentType.includes('octet-stream'),
            urlLower.includes('mining') && contentType.includes('octet-stream')
        ];
        
        return wasmIndicators.some(indicator => indicator);
    }

    isJavaScriptContent(contentType) {
        return contentType.includes('javascript') || 
               contentType.includes('application/json') ||
               contentType.includes('text/javascript') ||
               contentType.includes('application/x-javascript');
    }

    async saveWasmFromNetwork(url, buffer) {
        try {
            // Verificar se realmente é WASM checando magic number
            if (buffer.length >= 4) {
                const magicNumber = buffer.readUInt32LE(0);
                if (magicNumber !== 0x6d736100) { // '\0asm' em little endian
                    console.log(`Arquivo não é WASM válido: ${url}`);
                    return;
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
            console.log(`WASM salvo: ${filename} (${buffer.length} bytes)`);
        } catch (error) {
            this.emit('downloadError', { url, type: 'wasm', error: error.message });
        }
    }

    async downloadWasmResource(url, response) {
        try {
            const buffer = await response.buffer();
            
            // Verificar magic number do WASM
            if (buffer.length >= 4) {
                const magicNumber = buffer.readUInt32LE(0);
                if (magicNumber !== 0x6d736100) { // '\0asm' em little endian
                    console.log(`Arquivo não é WASM válido: ${url}`);
                    return;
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
            console.log(`WASM salvo: ${filename} (${buffer.length} bytes)`);
        } catch (error) {
            this.emit('downloadError', { url, type: 'wasm', error: error.message });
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
            this.emit('downloadError', { url, type: 'js', error: error.message });
        }
    }

    async saveHtmlContent(url, content) {
        try {
            const filename = this.generateFilename(url, 'html');
            const filePath = path.join(this.baseDir, 'html', filename);
            
            await fs.writeFile(filePath, content, 'utf8');
            
            this.emit('htmlSaved', { url, path: filePath, size: content.length });
        } catch (error) {
            this.emit('htmlSaveError', { url, error: error.message });
        }
    }

    async saveDynamicWasm(wasmData) {
        try {
            const { buffer, timestamp, url, context, size } = wasmData;
            const wasmBuffer = Buffer.from(buffer);
            
            // Verificar magic number novamente
            if (wasmBuffer.length >= 4) {
                const magicNumber = wasmBuffer.readUInt32LE(0);
                if (magicNumber !== 0x6d736100) {
                    console.log(`Buffer dinâmico não é WASM válido`);
                    return;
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
            
            console.log(`WASM dinâmico salvo: ${filename} (${wasmBuffer.length} bytes, ${context})`);
        } catch (error) {
            this.emit('dynamicWasmError', { error: error.message });
        }
    }

    generateFilename(url, extension) {
        try {
            const parsedUrl = new URL(url);
            let filename = path.basename(parsedUrl.pathname);
            
            if (!filename || filename === '/') {
                filename = 'index';
            }
            
            // Remover extensão existente e adicionar a nova
            filename = filename.replace(/\.[^.]*$/, '');
            filename = `${filename}_${Date.now()}.${extension}`;
            
            // Sanitizar nome do arquivo
            return filename.replace(/[^a-zA-Z0-9._-]/g, '_');
        } catch (error) {
            return `resource_${Date.now()}.${extension}`;
        }
    }

    async generateReport(duration) {
        const report = {
            sessionId: this.sessionId,
            timestamp: new Date().toISOString(),
            duration: `${(duration / 1000).toFixed(2)}s`,
            statistics: {
                pagesProcessed: this.state.crawledCount,
                pagesFailed: this.state.failedUrls.size,
                externalDomainsVisited: this.state.externalDomainCount.size,
                externalLinksPerDomain: Object.fromEntries(this.state.externalDomainCount),
                resources: {
                    wasm: this.resources.wasm.size,
                    js: this.resources.js.size
                }
            },
            failedUrls: Array.from(this.state.failedUrls),
            config: this.config
        };

    }

    getTotalResourceCount() {
        return this.resources.wasm.size + 
               this.resources.js.size;
    }

    async cleanup() {
        try {
            if (this.browser) {
                await this.browser.close();
            }
        } catch (error) {
            this.emit('cleanupError', { error: error.message });
        }
    }

    sleep(ms) {
        return new Promise(resolve => setTimeout(resolve, ms));
    }
}

// Implementação melhorada da PriorityQueue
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

// Sistema de uso com logging melhorado
async function main() {
    const targetUrl = process.argv[2];
    
    if (!targetUrl) {
        console.error('Uso: node crawler.js <URL>');
        console.error('Opções:');
        console.error('  --external              Permitir domínios externos');
        console.error('  --external-limit=N      Máximo N links por domínio externo (padrão: 3)');
        console.error('  --no-subs               Não permitir subdomínios');
        console.error('  --allow=dom1,dom2       Permitir domínios específicos');
        console.error('  --block=dom1,dom2       Bloquear domínios específicos');
        console.error('');
        console.error('Exemplos:');
        console.error('  node crawler.js https://example.com --external-limit=5');
        console.error('  node crawler.js https://example.com --external --block=ads.com,tracker.net');
        process.exit(1);
    }

    // Processar argumentos da linha de comando
    const args = process.argv.slice(3);
    const config = {
        maxDepth: 2,
        maxPages: 100,
        concurrentPages: 3,
        allowExternalDomains: args.includes('--external'),
        allowSubdomains: !args.includes('--no-subs'),
        maxExternalDepth: 1,              // Links externos só 1 nível
        maxExternalLinksPerDomain: 3,     // Máximo 3 links por domínio externo
        allowedDomains: [],
        blockedDomains: []
    };

    // Processar limite de links externos
    const externalLimitArg = args.find(arg => arg.startsWith('--external-limit='));
    if (externalLimitArg) {
        config.maxExternalLinksPerDomain = parseInt(externalLimitArg.split('=')[1]) || 3;
    }

    // Processar domínios permitidos
    const allowArg = args.find(arg => arg.startsWith('--allow='));
    if (allowArg) {
        config.allowedDomains = allowArg.split('=')[1].split(',');
    }

    // Processar domínios bloqueados
    const blockArg = args.find(arg => arg.startsWith('--block='));
    if (blockArg) {
        config.blockedDomains = blockArg.split('=')[1].split(',');
    }

    const crawler = new AdvancedCrawler(config);

    crawler.on('initialized', ({ targetUrl, baseDir }) => {
        console.log(`Crawler inicializado para: ${targetUrl}`);
        console.log(`Saída em: ${baseDir}`);
    });

    crawler.on('progress', ({ crawled, queued, active }) => {
        console.log(`Progresso: ${crawled} processadas, ${queued} na fila, ${active} ativas`);
    });

    crawler.on('pageProcessed', ({ url, depth, isExternal, size }) => {
        const type = isExternal ? '[EXT]' : '[INT]';
        console.log(`${type} Página processada: ${url} (depth: ${depth}, size: ${size} bytes)`);
    });

    crawler.on('externalLinkQueued', ({ url, domain, count }) => {
        console.log(`Link externo enfileirado: ${domain} (${count}/${crawler.config.maxExternalLinksPerDomain})`);
    });

    crawler.on('resourceSaved', ({ type, url, path }) => {
        console.log(`Recurso salvo [${type}]: ${path.split('/').pop()}`);
    });

    crawler.on('pageError', ({ url, error }) => {
        console.error(`Erro na página ${url}: ${error}`);
    });

    crawler.on('crawlCompleted', ({ duration, pagesProcessed, resourcesFound }) => {
        console.log(`Crawling concluído!`);
    });

    crawler.on('error', ({ stage, error }) => {
        console.error(`Erro no estágio '${stage}':`, error);
    });

    try {
        await crawler.init(targetUrl);
        await crawler.crawl();
    } catch (error) {
        console.error('Erro fatal:', error);
        process.exit(1);
    }
}

// Executar se for o módulo principal
if (require.main === module) {
    main();
}

module.exports = { AdvancedCrawler, PriorityQueue };