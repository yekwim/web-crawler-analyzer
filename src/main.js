#!/usr/bin/env node

const yargs = require('yargs/yargs');
const { hideBin } = require('yargs/helpers');
const chalk = require('chalk');
const fs = require('fs').promises;
const path = require('path');

// Importar módulos principais
const { AdvancedCrawler } = require('./crawler');
const { runCompleteAnalysis } = require('./obfuscation_analyzer');

class MainApplication {
    constructor() {
        this.config = null;
    }

    async loadConfig(configPath = './config.json') {
        try {
            const configContent = await fs.readFile(configPath, 'utf8');
            this.config = JSON.parse(configContent);
            return this.config;
        } catch (error) {
            console.warn(chalk.yellow(`⚠️ Não foi possível carregar ${configPath}, usando configuração padrão`));
            return this.getDefaultConfig();
        }
    }

    getDefaultConfig() {
        return {
            crawler: {
                maxDepth: 2,
                maxPages: 15,
                timeout: 45000,
                concurrentPages: 3,
                maxExternalLinksPerDomain: 3
            },
            analyzer: {
                suspicionThreshold: 0.6,
                enableDetailedAnalysis: true
                
            }
        };
    }

    async runCrawlAndAnalysis(targetUrl, options = {}) {
        try {
            console.log(chalk.blue('🚀 Iniciando Web Crawler + Análise de Ofuscação\n'));
            console.log(`🎯 URL alvo: ${targetUrl}`);
            
            // Configurar crawler
            const crawlerConfig = {
                ...this.config.crawler,
                ...options
            };

            console.log(`📋 Configuração: ${JSON.stringify(crawlerConfig, null, 2)}\n`);

            // Inicializar crawler
            const crawler = new AdvancedCrawler(crawlerConfig);
            
            // Event listeners
            this.setupCrawlerEvents(crawler);

            // Executar crawling
            console.log(chalk.cyan('🕷️ Iniciando crawling...\n'));
            await crawler.init(targetUrl);
            await crawler.crawl();

            console.log(chalk.green('\n✅ Crawling concluído!'));
            console.log(`📁 Arquivos salvos em: ${crawler.baseDir}\n`);

            // Executar análise de ofuscação
            if (options.skipAnalysis) {
                console.log(chalk.yellow('⏭️ Análise de ofuscação pulada'));
                return { crawlDir: crawler.baseDir };
            }

            console.log(chalk.cyan('🔍 Iniciando análise de ofuscação...\n'));
            const analysisResults = await runCompleteAnalysis(crawler.baseDir);

            console.log(chalk.green('\n🎉 Processo concluído com sucesso!'));
            
            return {
                crawlDir: crawler.baseDir,
                analysisResults
            };

        } catch (error) {
            console.error(chalk.red('\n❌ Erro durante execução:'), error.message);
            throw error;
        }
    }

    setupCrawlerEvents(crawler) {
        crawler.on('initialized', ({ targetUrl, baseDir }) => {
            console.log(`  📂 Diretório de saída: ${baseDir}`);
        });

        crawler.on('progress', ({ crawled, queued, active }) => {
            process.stdout.write(`\r  📊 Progresso: ${crawled} processadas, ${queued} na fila, ${active} ativas`);
        });

        crawler.on('pageProcessed', ({ url, depth, isExternal, size }) => {
            const type = isExternal ? '🌐' : '🏠';
            const shortUrl = url.length > 60 ? url.substring(0, 57) + '...' : url;
            console.log(`\n  ${type} ${shortUrl} (${(size/1024).toFixed(1)}KB)`);
        });

        crawler.on('resourceSaved', ({ type, path }) => {
            const filename = path.split('/').pop();
            console.log(`    💾 [${type.toUpperCase()}] ${filename}`);
        });

        crawler.on('externalLinkQueued', ({ domain, count }) => {
            console.log(`    🔗 Link externo: ${domain} (${count}/3)`);
        });

        crawler.on('pageError', ({ url, error }) => {
            console.log(`\n  ❌ Erro: ${url} - ${error}`);
        });
    }
}

// Configuração do CLI
const argv = yargs(hideBin(process.argv))
    .command('crawl <url>', 'Executar crawling de uma URL', (yargs) => {
        return yargs
            .positional('url', {
                describe: 'URL para fazer crawling',
                type: 'string'
            })
            .option('depth', {
                alias: 'd',
                type: 'number',
                description: 'Profundidade máxima',
                default: 2
            })
            .option('pages', {
                alias: 'p',
                type: 'number',
                description: 'Número máximo de páginas',
                default: 50
            })
            .option('external-limit', {
                alias: 'e',
                type: 'number',
                description: 'Limite de links externos por domínio',
                default: 3
            })
            .option('skip-analysis', {
                alias: 's',
                type: 'boolean',
                description: 'Pular análise de ofuscação',
                default: false
            })
            .option('config', {
                alias: 'c',
                type: 'string',
                description: 'Arquivo de configuração',
                default: './config.json'
            });
    })
    .command('analyze <dir>', 'Analisar diretório de crawl existente', (yargs) => {
        return yargs
            .positional('dir', {
                describe: 'Diretório com resultados do crawl',
                type: 'string'
            });
    })
    .option('verbose', {
        alias: 'v',
        type: 'boolean',
        description: 'Saída detalhada',
        default: false
    })
    .help()
    .alias('help', 'h')
    .example('$0 crawl https://example.com', 'Crawl básico')
    .example('$0 crawl https://example.com -d 3 -p 100', 'Crawl com profundidade 3 e 100 páginas')
    .example('$0 analyze ./crawl_output/crawl_example_com_*', 'Analisar crawl existente')
    .demandCommand(1, 'Você deve especificar um comando')
    .argv;

// Execução principal
async function main() {
    const app = new MainApplication();
    
    try {
        // Carregar configuração
        await app.loadConfig(argv.config);

        if (argv._.includes('crawl')) {
            const options = {
                maxDepth: argv.depth,
                maxPages: argv.pages,
                maxExternalLinksPerDomain: argv.externalLimit,
                skipAnalysis: argv.skipAnalysis
            };

            await app.runCrawlAndAnalysis(argv.url, options);

        } else if (argv._.includes('analyze')) {
            console.log(chalk.blue(`🔍 Analisando: ${argv.dir}\n`));
            const results = await runCompleteAnalysis(argv.dir);
            console.log(chalk.green('\n✅ Análise concluída!'));

        } else {
            console.log(chalk.red('❌ Comando não reconhecido'));
            process.exit(1);
        }

    } catch (error) {
        console.error(chalk.red('\n💥 Erro fatal:'), error.message);
        if (argv.verbose) {
            console.error(error.stack);
        }
        process.exit(1);
    }
}

// Executar se for o arquivo principal
if (require.main === module) {
    main();
}

module.exports = { MainApplication };