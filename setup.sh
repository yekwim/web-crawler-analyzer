#!/bin/bash

# setup.sh - Script de configuração rápida para o Web Crawler

set -e  # Parar em caso de erro

echo "🚀 Configuração Rápida - Web Crawler + Analisador de Ofuscação"
echo "============================================================="

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Função para logging colorido
log() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

warning() {
    echo -e "${YELLOW}[⚠]${NC} $1"
}

error() {
    echo -e "${RED}[✗]${NC} $1"
}

# Verificar se está executando no diretório correto
if [ ! -f "package.json" ]; then
    error "Execute este script no diretório raiz do projeto"
    exit 1
fi

# 1. Verificar Node.js
log "Verificando Node.js..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    success "Node.js encontrado: $NODE_VERSION"
    
    # Verificar versão mínima (v16+)
    NODE_MAJOR=$(echo $NODE_VERSION | cut -d'.' -f1 | sed 's/v//')
    if [ "$NODE_MAJOR" -lt 16 ]; then
        warning "Node.js v16+ recomendado (atual: $NODE_VERSION)"
    fi
else
    error "Node.js não encontrado. Instale em: https://nodejs.org/"
    exit 1
fi

# 2. Instalar dependências npm
log "Instalando dependências npm..."
if npm install; then
    success "Dependências npm instaladas"
else
    error "Falha ao instalar dependências npm"
    exit 1
fi

# 3. Verificar/Instalar Puppeteer dependencies
log "Verificando dependências do Puppeteer..."
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    if command -v apt-get &> /dev/null; then
        log "Instalando dependências do sistema (Ubuntu/Debian)..."
        sudo apt-get update
        sudo apt-get install -y \
            ca-certificates \
            fonts-liberation \
            libappindicator3-1 \
            libasound2 \
            libatk-bridge2.0-0 \
            libatk1.0-0 \
            libc6 \
            libcairo2 \
            libcups2 \
            libdbus-1-3 \
            libexpat1 \
            libfontconfig1 \
            libgbm1 \
            libgcc1 \
            libglib2.0-0 \
            libgtk-3-0 \
            libnspr4 \
            libnss3 \
            libpango-1.0-0 \
            libpangocairo-1.0-0 \
            libstdc++6 \
            libx11-6 \
            libx11-xcb1 \
            libxcb1 \
            libxcomposite1 \
            libxcursor1 \
            libxdamage1 \
            libxext6 \
            libxfixes3 \
            libxi6 \
            libxrandr2 \
            libxrender1 \
            libxss1 \
            libxtst6 \
            lsb-release \
            wget \
            xdg-utils
        success "Dependências do sistema instaladas"
    elif command -v yum &> /dev/null; then
        log "Instalando dependências do sistema (CentOS/RHEL)..."
        sudo yum install -y \
            alsa-lib \
            atk \
            cups-libs \
            gtk3 \
            libdrm \
            libXcomposite \
            libXcursor \
            libXdamage \
            libXext \
            libXi \
            libXrandr \
            libXScrnSaver \
            libXtst \
            pango \
            xorg-x11-fonts-100dpi \
            xorg-x11-fonts-75dpi \
            xorg-x11-fonts-cyrillic \
            xorg-x11-fonts-misc \
            xorg-x11-fonts-Type1 \
            xorg-x11-utils
        success "Dependências do sistema instaladas"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    success "macOS detectado - dependências do Puppeteer já incluídas"
fi

# 4. Verificar ferramentas WASM
log "Verificando ferramentas WebAssembly..."
WASM_TOOL=""

if command -v wasm-tools &> /dev/null; then
    WASM_TOOL="wasm-tools"
    success "wasm-tools encontrado"
elif command -v wasm2wat &> /dev/null; then
    WASM_TOOL="wasm2wat"
    success "wasm2wat encontrado"
else
    warning "Nenhuma ferramenta WASM encontrada"
    echo
    echo "Para análise completa de WebAssembly, instale uma das opções:"
    echo "  1. wasm-tools (Rust): cargo install wasm-tools"
    echo "  2. wabt: https://github.com/WebAssembly/wabt/releases"
    echo
    echo "O crawler funcionará sem essas ferramentas, mas pulará análise WASM."
fi

# 5. Criar estrutura de diretórios
log "Criando estrutura de diretórios..."
mkdir -p crawl_output
mkdir -p test_results
mkdir -p logs
success "Diretórios criados"

# 6. Criar arquivo de configuração de exemplo
log "Criando arquivo de configuração..."
cat > config.json << EOF
{
  "crawler": {
    "maxDepth": 2,
    "maxPages": 50,
    "timeout": 30000,
    "concurrentPages": 3,
    "maxExternalLinksPerDomain": 3,
    "userAgent": "WebCrawlerAnalyzer/1.0"
  },
  "analyzer": {
    "suspicionThreshold": 0.6,
    "enableDetailedAnalysis": true,
    "wasmToolsPath": "$WASM_TOOL"
  },
  "output": {
    "baseDir": "./crawl_output",
    "keepLogs": true
  }
}
EOF
success "Arquivo de configuração criado: config.json"

# 7. Testar instalação
log "Testando instalação..."
if node -e "require('puppeteer'); console.log('Puppeteer OK');" 2>/dev/null; then
    success "Puppeteer funcionando"
else
    warning "Problema com Puppeteer - pode ser necessário instalar dependências extras"
fi

# 9. Resumo final
echo
echo "🎉 CONFIGURAÇÃO CONCLUÍDA COM SUCESSO!"
echo "======================================"
echo
echo "📋 Próximos Passos:"
echo
echo "4. 🔍 Análise de ofuscação:"
echo "   node src/obfuscation_analyzer.js ./crawl_output/crawl_*"
echo
echo
echo "📁 Arquivos importantes:"
echo "  - config.json: Configurações principais"
echo "  - crawl_output/: Resultados do crawler"
echo "  - test_results/: Resultados dos testes"
echo

if [ -n "$WASM_TOOL" ]; then
    success "Ferramenta WASM: $WASM_TOOL ✓"
else
    warning "Ferramenta WASM: Não instalada ⚠️"
    echo "  Para análise WASM completa, instale wasm-tools ou wabt"
fi

echo
echo "🆘 Em caso de problemas:"
echo "  - Verifique os logs em ./logs/"
echo "  - Consulte a documentação em ./docs/"
echo "  - Execute: node test_runner.js help"

success "Setup concluído! Happy crawling! 🕷️"