// wasm-crawler-updated.js
// AdvancedCrawler atualizado com captura total de WASM

const puppeteer = require('puppeteer');
const fs = require('fs').promises;
const path = require('path');

(async () => {
    const browser = await puppeteer.launch({
        headless: false,
        args: [
            '--no-sandbox',
            '--disable-setuid-sandbox',
            '--disable-web-security',
            '--disable-features=VizDisplayCompositor'
        ]
    });

    const page = await browser.newPage();

    // Injetar interceptador para capturar todos os módulos WASM
    await page.evaluateOnNewDocument(() => {
        function captureWasmBuffer(buffer, context = 'unknown') {
            try {
                const uint8 = buffer instanceof ArrayBuffer ? new Uint8Array(buffer) : buffer;
                if (uint8.length >= 4 && uint8[0] === 0x00 && uint8[1] === 0x61 && uint8[2] === 0x73 && uint8[3] === 0x6D) {
                    const blob = new Blob([uint8]);
                    const url = URL.createObjectURL(blob);
                    console.log(`[WASM ${context}]`, url, `(${uint8.length} bytes)`);
                }
            } catch (e) {
                console.warn('Erro na captura WASM:', e);
            }
        }

        const WebAssemblyIntercept = {
            instantiate: WebAssembly.instantiate,
            compile: WebAssembly.compile,
            instantiateStreaming: WebAssembly.instantiateStreaming,
            compileStreaming: WebAssembly.compileStreaming,
            Module: WebAssembly.Module
        };

        WebAssembly.instantiate = async function(bufferSource, imports) {
            captureWasmBuffer(bufferSource, 'instantiate');
            return WebAssemblyIntercept.instantiate(bufferSource, imports);
        };

        WebAssembly.compile = async function(bufferSource) {
            captureWasmBuffer(bufferSource, 'compile');
            return WebAssemblyIntercept.compile(bufferSource);
        };

        WebAssembly.instantiateStreaming = async function(source, imports) {
            const resp = await source.clone().arrayBuffer();
            captureWasmBuffer(resp, 'instantiateStreaming');
            return WebAssemblyIntercept.instantiateStreaming(source, imports);
        };

        WebAssembly.compileStreaming = async function(source) {
            const resp = await source.clone().arrayBuffer();
            captureWasmBuffer(resp, 'compileStreaming');
            return WebAssemblyIntercept.compileStreaming(source);
        };

        WebAssembly.Module = function(bufferSource) {
            captureWasmBuffer(bufferSource, 'Module');
            return new WebAssemblyIntercept.Module(bufferSource);
        };

        const originalWorker = window.Worker;
        window.Worker = function (...args) {
            console.log('[Worker]', args[0]);
            return new originalWorker(...args);
        };

        const originalEval = window.eval;
        window.eval = function(code) {
            if (code.includes('WebAssembly')) console.log('[Eval WASM]', code.slice(0, 80));
            return originalEval(code);
        };

        const originalCreateObjectURL = URL.createObjectURL;
        URL.createObjectURL = function(blob) {
            if (blob.type === 'application/wasm') {
                const reader = new FileReader();
                reader.onload = () => captureWasmBuffer(reader.result, 'Blob');
                reader.readAsArrayBuffer(blob);
            }
            return originalCreateObjectURL(blob);
        };
    });

    // URL alvo
    const target = process.argv[2];
    if (!target) {
        console.error('Uso: node wasm-crawler-updated.js <URL>');
        process.exit(1);
    }

    await page.goto(target, { waitUntil: 'networkidle2', timeout: 60000 });
    await page.waitForTimeout(8000);

    console.log('Finalizado. Interceptações de WASM foram registradas no console.');
    await browser.close();
})();
