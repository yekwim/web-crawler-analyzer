const fs = require('fs').promises;
const path = require('path');
const { spawn } = require('child_process');

// Dependências para AST (instalar com: npm install esprima escodegen estraverse)
let esprima, escodegen, estraverse;
try {
    esprima = require('esprima');
    escodegen = require('escodegen');
    estraverse = require('estraverse');
} catch (error) {
    console.warn('Dependências AST não encontradas. Instale com: npm install esprima escodegen estraverse');
}

class DeobfuscationAnalyzer {
    constructor(options = {}) {
        this.config = {
            wasmToolsPath: options.wasmToolsPath || 'wasm-tools',
            outputDir: options.outputDir || './deobfuscation_output',
            generateAST: options.generateAST !== false, // true por padrão
            deobfuscate: options.deobfuscate !== false, // true por padrão
            ...options
        };
        
        this.deobfuscators = {
            js: new JavaScriptDeobfuscator(),
            wasm: new WasmDeobfuscator()
        };
        
        this.stats = {
            filesProcessed: 0,
            filesDeobfuscated: 0,
            astGenerated: 0,
            errors: 0
        };
    }

    async processDirectory(crawlOutputDir) {
        try {
            await this.ensureOutputDir();
            
            console.log('Iniciando deofuscação e geração de AST...');
            
            // Processar arquivos JavaScript
            const jsDir = path.join(crawlOutputDir, 'js');
            if (await this.directoryExists(jsDir)) {
                await this.processJavaScriptFiles(jsDir);
            }
            
            // Processar arquivos WASM
            const wasmDir = path.join(crawlOutputDir, 'wasm');
            if (await this.directoryExists(wasmDir)) {
                await this.processWasmFiles(wasmDir);
            }
            
            // Gerar relatório final
            await this.generateSummaryReport();
            
            console.log(`Processamento concluído:`);
            console.log(`   - Arquivos processados: ${this.stats.filesProcessed}`);
            console.log(`   - Arquivos deofuscados: ${this.stats.filesDeobfuscated}`);
            console.log(`   - ASTs geradas: ${this.stats.astGenerated}`);
            console.log(`   - Erros: ${this.stats.errors}`);
            
            return this.stats;
            
        } catch (error) {
            console.error('Erro no processamento:', error);
            throw error;
        }
    }

    async processJavaScriptFiles(jsDir) {
        try {
            const files = await fs.readdir(jsDir);
            const jsFiles = files.filter(file => file.endsWith('.js'));
            
            console.log(`Processando ${jsFiles.length} arquivos JavaScript...`);
            
            for (const file of jsFiles) {
                const filePath = path.join(jsDir, file);
                await this.processJavaScriptFile(filePath);
            }
        } catch (error) {
            console.error('Erro ao processar JS:', error);
            this.stats.errors++;
        }
    }

    async processJavaScriptFile(filePath) {
        try {
            const content = await fs.readFile(filePath, 'utf8');
            const fileName = path.basename(filePath, '.js');
            
            console.log(`  Processando: ${fileName}.js`);
            this.stats.filesProcessed++;
            
            let processedContent = content;
            let wasDeobfuscated = false;
            
            // Tentar deofuscar se solicitado
            if (this.config.deobfuscate) {
                const deobfuscationResult = await this.deobfuscators.js.deobfuscate(content, fileName);
                if (deobfuscationResult.success) {
                    processedContent = deobfuscationResult.code;
                    wasDeobfuscated = true;
                    this.stats.filesDeobfuscated++;
                    
                    // Salvar versão deofuscada
                    const deobfuscatedPath = path.join(this.config.outputDir, 'deobfuscated', `${fileName}_clean.js`);
                    await fs.writeFile(deobfuscatedPath, processedContent);
                    
                    // Salvar relatório de deofuscação
                    await this.saveDeobfuscationReport(fileName, deobfuscationResult);
                }
            }
            
            // Gerar AST se solicitado e dependências disponíveis
            if (this.config.generateAST && esprima) {
                try {
                    const ast = esprima.parseScript(processedContent, {
                        tolerant: true,
                        range: true,
                        loc: true,
                        comments: true,
                        attachComments: true
                    });
                    
                    // Analisar AST
                    const analysis = await this.analyzeAST(ast, fileName);
                    
                    // Salvar AST
                    await this.saveAST(fileName, ast, analysis);
                    this.stats.astGenerated++;
                    
                } catch (astError) {
                    console.warn(`  Erro ao gerar AST para ${fileName}: ${astError.message}`);
                }
            }
            
        } catch (error) {
            console.error(`Erro ao processar ${filePath}:`, error);
            this.stats.errors++;
        }
    }

    async processWasmFiles(wasmDir) {
        try {
            const files = await fs.readdir(wasmDir);
            const wasmFiles = files.filter(file => file.endsWith('.wasm'));
            
            console.log(`Processando ${wasmFiles.length} arquivos WASM...`);
            
            for (const file of wasmFiles) {
                const filePath = path.join(wasmDir, file);
                await this.processWasmFile(filePath);
            }
        } catch (error) {
            console.error('Erro ao processar WASM:', error);
            this.stats.errors++;
        }
    }

    async processWasmFile(filePath) {
        try {
            const fileName = path.basename(filePath, '.wasm');
            console.log(`  Processando: ${fileName}.wasm`);
            this.stats.filesProcessed++;
            
            // Converter WASM para WAT
            const watContent = await this.convertWasmToWat(filePath);
            if (!watContent) {
                console.warn(`Falha ao converter ${fileName} para WAT`);
                return;
            }
            
            // Tentar deofuscar WASM
            if (this.config.deobfuscate) {
                const deobfuscationResult = await this.deobfuscators.wasm.deobfuscate(watContent, fileName);
                if (deobfuscationResult.success) {
                    // Salvar WAT deofuscado
                    const cleanWatPath = path.join(this.config.outputDir, 'deobfuscated', `${fileName}_clean.wat`);
                    await fs.writeFile(cleanWatPath, deobfuscationResult.code);
                    
                    this.stats.filesDeobfuscated++;
                    await this.saveDeobfuscationReport(fileName, deobfuscationResult);
                }
            }
            
            // Salvar WAT original
            const watPath = path.join(this.config.outputDir, 'wat', `${fileName}.wat`);
            await fs.writeFile(watPath, watContent);
            
            // Gerar análise estrutural WASM
            const wasmAnalysis = await this.analyzeWasmStructure(watContent, fileName);
            await this.saveWasmAnalysis(fileName, wasmAnalysis);
            
        } catch (error) {
            console.error(`Erro ao processar ${filePath}:`, error);
            this.stats.errors++;
        }
    }

    async analyzeAST(ast, fileName) {
        const analysis = {
            fileName,
            nodeTypes: {},
            complexity: 0,
            functions: [],
            variables: [],
            strings: [],
            suspiciousPatterns: [],
            structure: {
                depth: 0,
                nodes: 0
            }
        };

        let currentDepth = 0;
        let maxDepth = 0;

        estraverse.traverse(ast, {
            enter: function(node, parent) {
                currentDepth++;
                maxDepth = Math.max(maxDepth, currentDepth);
                analysis.structure.nodes++;
                
                // Contar tipos de nós
                analysis.nodeTypes[node.type] = (analysis.nodeTypes[node.type] || 0) + 1;
                
                // Extrair funções
                if (node.type === 'FunctionDeclaration' || node.type === 'FunctionExpression') {
                    analysis.functions.push({
                        name: node.id ? node.id.name : '<anonymous>',
                        params: node.params.map(p => p.name || p.type),
                        line: node.loc ? node.loc.start.line : 'unknown'
                    });
                }
                
                // Extrair variáveis
                if (node.type === 'VariableDeclarator' && node.id.name) {
                    analysis.variables.push({
                        name: node.id.name,
                        line: node.loc ? node.loc.start.line : 'unknown'
                    });
                }
                
                // Extrair strings
                if (node.type === 'Literal' && typeof node.value === 'string') {
                    analysis.strings.push({
                        value: node.value.length > 50 ? node.value.substring(0, 50) + '...' : node.value,
                        length: node.value.length,
                        line: node.loc ? node.loc.start.line : 'unknown'
                    });
                }
                
                // Detectar padrões suspeitos
                if (node.type === 'CallExpression') {
                    if (node.callee.name === 'eval') {
                        analysis.suspiciousPatterns.push({
                            type: 'eval_usage',
                            line: node.loc ? node.loc.start.line : 'unknown'
                        });
                    }
                    
                    if (node.callee.type === 'MemberExpression' && 
                        node.callee.object.name === 'String' && 
                        node.callee.property.name === 'fromCharCode') {
                        analysis.suspiciousPatterns.push({
                            type: 'string_fromCharCode',
                            line: node.loc ? node.loc.start.line : 'unknown'
                        });
                    }
                }
            },
            
            leave: function(node, parent) {
                currentDepth--;
            }
        });

        analysis.structure.depth = maxDepth;
        analysis.complexity = this.calculateComplexityScore(analysis);

        return analysis;
    }

    calculateComplexityScore(analysis) {
        let score = 0;
        
        // Complexidade baseada em tipos de nós
        score += (analysis.nodeTypes.IfStatement || 0) * 1;
        score += (analysis.nodeTypes.WhileStatement || 0) * 2;
        score += (analysis.nodeTypes.ForStatement || 0) * 2;
        score += (analysis.nodeTypes.SwitchStatement || 0) * 3;
        score += (analysis.nodeTypes.TryStatement || 0) * 2;
        score += (analysis.nodeTypes.CallExpression || 0) * 0.5;
        
        // Penalidade por profundidade excessiva
        if (analysis.structure.depth > 10) {
            score += (analysis.structure.depth - 10) * 2;
        }
        
        return Math.round(score);
    }

    async analyzeWasmStructure(watContent, fileName) {
        const analysis = {
            fileName,
            functions: [],
            imports: [],
            exports: [],
            memory: {},
            tables: [],
            globals: [],
            dataSegments: 0,
            instructions: {}
        };

        // Extrair funções
        const funcMatches = watContent.matchAll(/\(func\s+(\$[^\s)]*)?[^)]*\)/g);
        for (const match of funcMatches) {
            analysis.functions.push({
                name: match[1] || '<unnamed>',
                position: match.index
            });
        }

        // Extrair imports
        const importMatches = watContent.matchAll(/\(import\s+"([^"]+)"\s+"([^"]+)"\s*\(([^)]+)\)/g);
        for (const match of importMatches) {
            analysis.imports.push({
                module: match[1],
                name: match[2],
                type: match[3]
            });
        }

        // Extrair exports
        const exportMatches = watContent.matchAll(/\(export\s+"([^"]+)"\s*\(([^)]+)\)/g);
        for (const match of exportMatches) {
            analysis.exports.push({
                name: match[1],
                type: match[2]
            });
        }

        // Contar segmentos de dados
        analysis.dataSegments = (watContent.match(/\(data/g) || []).length;

        // Contar instruções comuns
        const commonInstructions = ['call', 'get_local', 'set_local', 'i32.const', 'i32.add', 'br_if'];
        for (const instruction of commonInstructions) {
            const regex = new RegExp(`\\b${instruction}\\b`, 'g');
            analysis.instructions[instruction] = (watContent.match(regex) || []).length;
        }

        return analysis;
    }

    async saveAST(fileName, ast, analysis) {
        // Salvar AST completa
        const astPath = path.join(this.config.outputDir, 'ast', `${fileName}_ast.json`);
        await fs.writeFile(astPath, JSON.stringify(ast, null, 2));
        
        // Salvar análise da AST em formato legível
        const analysisPath = path.join(this.config.outputDir, 'ast', `${fileName}_analysis.txt`);
        let report = `# ANÁLISE AST: ${fileName}\n\n`;
        
        report += `## ESTATÍSTICAS GERAIS\n`;
        report += `- Total de nós: ${analysis.structure.nodes}\n`;
        report += `- Profundidade máxima: ${analysis.structure.depth}\n`;
        report += `- Score de complexidade: ${analysis.complexity}\n\n`;
        
        report += `## TIPOS DE NÓS\n`;
        for (const [type, count] of Object.entries(analysis.nodeTypes)) {
            report += `- ${type}: ${count}\n`;
        }
        
        report += `\n## FUNÇÕES (${analysis.functions.length})\n`;
        analysis.functions.forEach(func => {
            report += `- ${func.name}(${func.params.join(', ')}) [linha ${func.line}]\n`;
        });
        
        report += `\n## VARIÁVEIS (${analysis.variables.length})\n`;
        analysis.variables.slice(0, 20).forEach(variable => {
            report += `- ${variable.name} [linha ${variable.line}]\n`;
        });
        if (analysis.variables.length > 20) {
            report += `... e mais ${analysis.variables.length - 20} variáveis\n`;
        }
        
        if (analysis.suspiciousPatterns.length > 0) {
            report += `\n## PADRÕES SUSPEITOS\n`;
            analysis.suspiciousPatterns.forEach(pattern => {
                report += `- ${pattern.type} [linha ${pattern.line}]\n`;
            });
        }
        
        await fs.writeFile(analysisPath, report);
    }

    async saveWasmAnalysis(fileName, analysis) {
        const analysisPath = path.join(this.config.outputDir, 'wasm_analysis', `${fileName}_structure.txt`);
        
        let report = `# ANÁLISE ESTRUTURAL WASM: ${fileName}\n\n`;
        
        report += `## FUNÇÕES (${analysis.functions.length})\n`;
        analysis.functions.forEach(func => {
            report += `- ${func.name}\n`;
        });
        
        report += `\n## IMPORTS (${analysis.imports.length})\n`;
        analysis.imports.forEach(imp => {
            report += `- ${imp.module}.${imp.name} (${imp.type})\n`;
        });
        
        report += `\n## EXPORTS (${analysis.exports.length})\n`;
        analysis.exports.forEach(exp => {
            report += `- ${exp.name} (${exp.type})\n`;
        });
        
        report += `\n## ESTATÍSTICAS\n`;
        report += `- Segmentos de dados: ${analysis.dataSegments}\n`;
        
        report += `\n## INSTRUÇÕES COMUNS\n`;
        for (const [instruction, count] of Object.entries(analysis.instructions)) {
            if (count > 0) {
                report += `- ${instruction}: ${count}\n`;
            }
        }
        
        await fs.writeFile(analysisPath, report);
    }

    async saveDeobfuscationReport(fileName, result) {
        const reportPath = path.join(this.config.outputDir, 'reports', `${fileName}_deobfuscation.txt`);
        
        let report = `# RELATÓRIO DE DEOFUSCAÇÃO: ${fileName}\n\n`;
        report += `Status: ${result.success ? 'SUCESSO' : 'FALHA'}\n\n`;
        
        if (result.techniques) {
            report += `## TÉCNICAS APLICADAS\n`;
            result.techniques.forEach(technique => {
                report += `- ${technique}\n`;
            });
            report += '\n';
        }
        
        if (result.metrics) {
            report += `## MÉTRICAS\n`;
            report += `- Tamanho original: ${result.metrics.originalSize} bytes\n`;
            report += `- Tamanho final: ${result.metrics.finalSize} bytes\n`;
            report += `- Redução: ${((1 - result.metrics.finalSize/result.metrics.originalSize) * 100).toFixed(1)}%\n\n`;
        }
        
        if (result.warnings && result.warnings.length > 0) {
            report += `## AVISOS\n`;
            result.warnings.forEach(warning => {
                report += `- ${warning}\n`;
            });
        }
        
        await fs.writeFile(reportPath, report);
    }

    async generateSummaryReport() {
        const reportPath = path.join(this.config.outputDir, 'summary_report.txt');
        
        let report = '# RELATÓRIO RESUMO DE PROCESSAMENTO\n\n';
        report += `Gerado em: ${new Date().toISOString()}\n\n`;
        
        report += '## ESTATÍSTICAS\n';
        report += `- Arquivos processados: ${this.stats.filesProcessed}\n`;
        report += `- Arquivos deofuscados: ${this.stats.filesDeobfuscated}\n`;
        report += `- ASTs geradas: ${this.stats.astGenerated}\n`;
        report += `- Erros encontrados: ${this.stats.errors}\n\n`;
        
        if (this.stats.filesDeobfuscated > 0) {
            const successRate = ((this.stats.filesDeobfuscated / this.stats.filesProcessed) * 100).toFixed(1);
            report += `Taxa de sucesso na deofuscação: ${successRate}%\n\n`;
        }
        
        report += '## ARQUIVOS GERADOS\n';
        report += `- Códigos deofuscados: ./deobfuscated/\n`;
        if (this.config.generateAST) {
            report += `- ASTs e análises: ./ast/\n`;
        }
        report += `- Estruturas WASM: ./wasm_analysis/\n`;
        report += `- Relatórios detalhados: ./reports/\n`;
        
        await fs.writeFile(reportPath, report);
    }

    async convertWasmToWat(wasmPath) {
        return new Promise((resolve, reject) => {
            const process = spawn(this.config.wasmToolsPath, ['print', wasmPath]);
            let watContent = '';
            let errorOutput = '';
            
            process.stdout.on('data', (data) => {
                watContent += data.toString();
            });
            
            process.stderr.on('data', (data) => {
                errorOutput += data.toString();
            });
            
            process.on('close', (code) => {
                if (code === 0) {
                    resolve(watContent);
                } else {
                    console.warn(`wasm-tools failed for ${wasmPath}: ${errorOutput}`);
                    resolve(null);
                }
            });
            
            process.on('error', (error) => {
                // Fallback para wasm2wat
                this.convertWithWasm2Wat(wasmPath).then(resolve).catch(reject);
            });
        });
    }

    async convertWithWasm2Wat(wasmPath) {
        return new Promise((resolve) => {
            const process = spawn('wasm2wat', [wasmPath]);
            let watContent = '';
            
            process.stdout.on('data', (data) => {
                watContent += data.toString();
            });
            
            process.on('close', (code) => {
                resolve(code === 0 ? watContent : null);
            });
            
            process.on('error', () => resolve(null));
        });
    }

    async ensureOutputDir() {
        const dirs = ['', 'deobfuscated', 'ast', 'wat', 'wasm_analysis', 'reports'];
        for (const dir of dirs) {
            const fullPath = path.join(this.config.outputDir, dir);
            await fs.mkdir(fullPath, { recursive: true });
        }
    }

    async directoryExists(dirPath) {
        try {
            const stat = await fs.stat(dirPath);
            return stat.isDirectory();
        } catch {
            return false;
        }
    }
}

class JavaScriptDeobfuscator {
    async deobfuscate(content, fileName) {
        const result = {
            success: false,
            code: content,
            techniques: [],
            warnings: [],
            metrics: {
                originalSize: content.length,
                finalSize: content.length
            }
        };

        let processedCode = content;
        
        try {
            // 1. Decodificar strings hexadecimais
            processedCode = this.decodeHexStrings(processedCode, result);
            
            // 2. Decodificar strings unicode
            processedCode = this.decodeUnicodeStrings(processedCode, result);
            
            // 3. Resolver String.fromCharCode
            processedCode = this.resolveFromCharCode(processedCode, result);
            
            // 4. Decodificar base64
            processedCode = this.decodeBase64Strings(processedCode, result);
            
            // 5. Limpar split/join desnecessários
            processedCode = this.cleanSplitJoin(processedCode, result);
            
            // 6. Simplificar expressões matemáticas simples
            processedCode = this.simplifyMathExpressions(processedCode, result);
            
            // 7. Formatar código (básico)
            processedCode = this.formatCode(processedCode, result);
            
            result.code = processedCode;
            result.metrics.finalSize = processedCode.length;
            result.success = result.techniques.length > 0 || processedCode !== content;
            
        } catch (error) {
            result.warnings.push(`Erro durante deofuscação: ${error.message}`);
        }

        return result;
    }

    decodeHexStrings(code, result) {
        const hexPattern = /\\x([0-9a-fA-F]{2})/g;
        let hasChanges = false;
        
        const newCode = code.replace(hexPattern, (match, hex) => {
            hasChanges = true;
            return String.fromCharCode(parseInt(hex, 16));
        });
        
        if (hasChanges) {
            result.techniques.push('hex_string_decoding');
        }
        
        return newCode;
    }

    decodeUnicodeStrings(code, result) {
        const unicodePattern = /\\u([0-9a-fA-F]{4})/g;
        let hasChanges = false;
        
        const newCode = code.replace(unicodePattern, (match, unicode) => {
            hasChanges = true;
            return String.fromCharCode(parseInt(unicode, 16));
        });
        
        if (hasChanges) {
            result.techniques.push('unicode_string_decoding');
        }
        
        return newCode;
    }

    resolveFromCharCode(code, result) {
        // Padrão simples: String.fromCharCode(num1, num2, ...)
        const fromCharCodePattern = /String\.fromCharCode\s*\(\s*((?:\d+\s*,?\s*)+)\)/g;
        let hasChanges = false;
        
        const newCode = code.replace(fromCharCodePattern, (match, numbers) => {
            try {
                const nums = numbers.split(',').map(n => parseInt(n.trim())).filter(n => !isNaN(n));
                if (nums.length > 0) {
                    hasChanges = true;
                    const decoded = String.fromCharCode(...nums);
                    return `"${decoded.replace(/"/g, '\\"')}"`;
                }
            } catch (e) {
                // Se falhar, manter original
            }
            return match;
        });
        
        if (hasChanges) {
            result.techniques.push('fromCharCode_resolution');
        }
        
        return newCode;
    }

    decodeBase64Strings(code, result) {
        const base64Pattern = /atob\s*\(\s*["']([A-Za-z0-9+/=]+)["']\s*\)/g;
        let hasChanges = false;
        
        const newCode = code.replace(base64Pattern, (match, base64) => {
            try {
                const decoded = Buffer.from(base64, 'base64').toString('utf8');
                hasChanges = true;
                return `"${decoded.replace(/"/g, '\\"')}"`;
            } catch (e) {
                result.warnings.push(`Falha ao decodificar base64: ${base64.substring(0, 20)}...`);
                return match;
            }
        });
        
        if (hasChanges) {
            result.techniques.push('base64_decoding');
        }
        
        return newCode;
    }

    cleanSplitJoin(code, result) {
        // Padrão: "string".split("delim").join("replacement")
        const splitJoinPattern = /["']([^"']+)["']\.split\s*\(\s*["']([^"']*)["']\s*\)\.join\s*\(\s*["']([^"']*)["']\s*\)/g;
        let hasChanges = false;
        
        const newCode = code.replace(splitJoinPattern, (match, str, delimiter, replacement) => {
            try {
                const result_str = str.split(delimiter).join(replacement);
                hasChanges = true;
                return `"${result_str.replace(/"/g, '\\"')}"`;
            } catch (e) {
                return match;
            }
        });
        
        if (hasChanges) {
            result.techniques.push('split_join_simplification');
        }
        
        return newCode;
    }

    simplifyMathExpressions(code, result) {
        const mathPattern = /\(\s*(\d+)\s*([+\-*/])\s*(\d+)\s*\)/g;
        let hasChanges = false;
        
        const newCode = code.replace(mathPattern, (match, num1, op, num2) => {
            try {
                const a = parseInt(num1);
                const b = parseInt(num2);
                let result_val;
                
                switch (op) {
                    case '+': result_val = a + b; break;
                    case '-': result_val = a - b; break;
                    case '*': result_val = a * b; break;
                    case '/': result_val = Math.floor(a / b); break;
                    default: return match;
                }
                
                hasChanges = true;
                return result_val.toString();
            } catch (e) {
                return match;
            }
        });
        
        if (hasChanges) {
            result.techniques.push('math_expression_simplification');
        }
        
        return newCode;
    }

    formatCode(code, result) {
        // Formatação básica: adicionar quebras de linha após ; e {
        let formatted = code
            .replace(/;\s*(?=[a-zA-Z$_])/g, ';\n')
            .replace(/\{\s*(?=[a-zA-Z$_])/g, '{\n    ')
            .replace(/\}\s*(?=[a-zA-Z$_])/g, '}\n')
            .replace(/,\s*(?=[a-zA-Z$_])/g, ', ');
        
        if (formatted !== code) {
            result.techniques.push('basic_formatting');
        }
        
        return formatted;
    }
}

class WasmDeobfuscator {
    async deobfuscate(watContent, fileName) {
        const result = {
            success: false,
            code: watContent,
            techniques: [],
            warnings: [],
            metrics: {
                originalSize: watContent.length,
                finalSize: watContent.length
            }
        };

        let processedContent = watContent;
        
        try {
            // 1. Renomear funções ofuscadas
            processedContent = this.renameFunctions(processedContent, result);
            
            // 2. Renomear exports ofuscados
            processedContent = this.renameExports(processedContent, result);
            
            // 3. Adicionar comentários explicativos
            processedContent = this.addComments(processedContent, result);
            
            // 4. Formatar WAT
            processedContent = this.formatWat(processedContent, result);
            
            result.code = processedContent;
            result.metrics.finalSize = processedContent.length;
            result.success = result.techniques.length > 0;
            
        } catch (error) {
            result.warnings.push(`Erro durante deofuscação WASM: ${error.message}`);
        }

        return result;
    }

    renameFunctions(wat, result) {
        let hasChanges = false;
        let funcCounter = 0;
        
        // Mapear funções ofuscadas para nomes legíveis
        const funcMap = new Map();
        
        // Encontrar funções com nomes ofuscados
        const funcPattern = /\(func\s+(\$[a-fA-F0-9]{8,}|\$[a-zA-Z]{1,2}[0-9]+|\$_+[a-zA-Z0-9]*)/g;
        let match;
        
        while ((match = funcPattern.exec(wat)) !== null) {
            const obfuscatedName = match[1];
            if (!funcMap.has(obfuscatedName)) {
                const newName = `$func_${funcCounter++}`;
                funcMap.set(obfuscatedName, newName);
                hasChanges = true;
            }
        }
        
        // Aplicar renomeações
        let newWat = wat;
        for (const [oldName, newName] of funcMap) {
            const regex = new RegExp('\\' + oldName + '\\b', 'g');
            newWat = newWat.replace(regex, newName);
        }
        
        if (hasChanges) {
            result.techniques.push('function_renaming');
            result.warnings.push(`Renomeadas ${funcMap.size} funções ofuscadas`);
        }
        
        return newWat;
    }

    renameExports(wat, result) {
        let hasChanges = false;
        let exportCounter = 0;
        
        // Renomear exports com nomes ofuscados
        const exportPattern = /\(export\s+"([a-fA-F0-9]{8,}|[a-zA-Z]{1,2}[0-9]+)"/g;
        
        const newWat = wat.replace(exportPattern, (match, exportName) => {
            // Verificar se é realmente ofuscado
            if (/^[a-fA-F0-9]{8,}$/.test(exportName) || /^[a-zA-Z]{1,2}[0-9]+$/.test(exportName)) {
                hasChanges = true;
                return match.replace(exportName, `export_${exportCounter++}`);
            }
            return match;
        });
        
        if (hasChanges) {
            result.techniques.push('export_renaming');
        }
        
        return newWat;
    }

    addComments(wat, result) {
        let hasChanges = false;
        let newWat = wat;
        
        // Adicionar comentários para seções principais
        if (wat.includes('(import')) {
            newWat = newWat.replace('(import', ';; Imported functions and objects\n  (import');
            hasChanges = true;
        }
        
        if (wat.includes('(export')) {
            newWat = newWat.replace(/(\(export[^)]*\))/g, ';; Exported function\n  $1');
            hasChanges = true;
        }
        
        if (wat.includes('(memory')) {
            newWat = newWat.replace('(memory', ';; Memory configuration\n  (memory');
            hasChanges = true;
        }
        
        if (hasChanges) {
            result.techniques.push('comment_addition');
        }
        
        return newWat;
    }

    formatWat(wat, result) {
        let hasChanges = false;
        
        // Formatação básica do WAT
        let formatted = wat
            .replace(/\(\s*([a-zA-Z_]+)/g, '($1')  // Remover espaços desnecessários
            .replace(/\s+/g, ' ')  // Normalizar espaços
            .replace(/\n\s*\n/g, '\n')  // Remover linhas vazias duplas
            .split('\n')
            .map(line => line.trim())
            .filter(line => line.length > 0)
            .join('\n');
        
        if (formatted !== wat.trim()) {
            hasChanges = true;
            result.techniques.push('wat_formatting');
        }
        
        return formatted;
    }
}

// Classe principal de integração
class DeobfuscationIntegration {
    static async processFiles(crawlOutputDir, options = {}) {
        const analyzer = new DeobfuscationAnalyzer(options);
        return await analyzer.processDirectory(crawlOutputDir);
    }

    static async generateCompleteReport(crawlOutputDir, options = {}) {
        const stats = await this.processFiles(crawlOutputDir, options);
        
        const report = {
            timestamp: new Date().toISOString(),
            summary: stats
        };

        return report;
    }
}

// Verificador de dependências
class DependencyChecker {
    static async checkDependencies() {
        const results = {
            wasm: false,
            ast: false,
            recommendations: []
        };

        /* Verificar ferramentas WASM
        try {
            await this.runCommand('wasm-tools', ['--version']);
            results.wasm = true;
        } catch {
            try {
                await this.runCommand('wasm2wat', ['--version']);
                results.wasm = true;
            } catch {
                results.recommendations.push({
                    type: 'INSTALL_WASM_TOOLS',
                    description: 'Instalar ferramentas WASM para processamento completo',
                    commands: [
                        'cargo install wasm-tools',
                        'ou baixar wabt: https://github.com/WebAssembly/wabt'
                    ]
                });
            }
        }*/

        // Verificar dependências AST
        try {
            require('esprima');
            require('escodegen');
            require('estraverse');
            results.ast = true;
        } catch {
            results.recommendations.push({
                type: 'INSTALL_AST_DEPS',
                description: 'Instalar dependências para geração de AST',
                commands: ['npm install esprima escodegen estraverse']
            });
        }

        return results;
    }

    static runCommand(command, args) {
        return new Promise((resolve, reject) => {
            const process = spawn(command, args);
            process.on('close', (code) => {
                if (code === 0) resolve();
                else reject(new Error(`Command failed: ${command}`));
            });
            process.on('error', reject);
        });
    }
}

// Função principal para uso direto
async function runDeobfuscationAnalysis(crawlOutputDir, options = {}) {
    try {
        console.log('Verificando dependências...');
        const deps = await DependencyChecker.checkDependencies();
        
        if (deps.recommendations.length > 0) {
            console.log('Dependências faltantes:');
            deps.recommendations.forEach(rec => {
                console.log(`   ${rec.description}`);
                rec.commands.forEach(cmd => console.log(`   → ${cmd}`));
            });
            console.log('');
        }

        console.log('Iniciando análise completa...');
        const report = await DeobfuscationIntegration.generateCompleteReport(crawlOutputDir, {
            generateAST: deps.ast,
            deobfuscate: true,
            ...options
        });

        console.log('\nRELATÓRIO FINAL');
        console.log('==================');
        console.log(`Arquivos processados: ${report.summary.filesProcessed}`);
        console.log(`Arquivos deofuscados: ${report.summary.filesDeobfuscated}`);
        console.log(`ASTs geradas: ${report.summary.astGenerated}`);
        console.log(`Erros: ${report.summary.errors}`);

        return report;

    } catch (error) {
        console.error('Erro na análise:', error);
        throw error;
    }
}

// Exportações
module.exports = {
    DeobfuscationAnalyzer,
    JavaScriptDeobfuscator,
    WasmDeobfuscator,
    DeobfuscationIntegration,
    DependencyChecker,
    runDeobfuscationAnalysis
};

// Uso via linha de comando
if (require.main === module) {
    const crawlDir = process.argv[2];
    
    if (!crawlDir) {
        console.error('Uso: node deobfuscator.js <crawl_output_directory>');
        console.error('');
        console.error('Exemplo:');
        console.error('  node deobfuscator.js ./crawl_output/crawl_example_com_2025-08-04');
        console.error('');
        console.error('Opções via variáveis de ambiente:');
        console.error('  DISABLE_AST=1     - Desabilitar geração de AST');
        console.error('  DISABLE_DEOBF=1   - Desabilitar deofuscação');
        console.error('  OUTPUT_DIR=path   - Diretório de saída customizado');
        process.exit(1);
    }

    const options = {
        generateAST: !process.env.DISABLE_AST,
        deobfuscate: !process.env.DISABLE_DEOBF,
        outputDir: process.env.OUTPUT_DIR || './deobfuscation_output'
    };

    runDeobfuscationAnalysis(crawlDir, options)
        .then(() => {
            console.log('Análise concluída com sucesso!');
            console.log(`Resultados salvos em: ${options.outputDir}`);
        })
        .catch((error) => {
            console.error('Falha na análise:', error.message);
            process.exit(1);
        });
}