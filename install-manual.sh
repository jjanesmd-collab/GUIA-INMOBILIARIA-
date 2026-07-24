#!/bin/bash

# 📝 Instalación Manual Sin Docker

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════════╗"
echo "║  🛠️  INSTALACIÓN MANUAL - REAL ESTATE GUARDIAN                                      ║"
echo "║  Sin Docker - Instalación directa                                                  ║"
echo "╚════════════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Verificar Node.js
echo "📋 Paso 1: Verificando Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no está instalado"
    echo "Descargar desde: https://nodejs.org/"
    exit 1
fi
echo "✅ Node.js instalado"
node --version
echo ""

# Verificar Python
echo "📋 Paso 2: Verificando Python..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 no está instalado"
    echo "Descargar desde: https://python.org/"
    exit 1
fi
echo "✅ Python 3 instalado"
python3 --version
echo ""

# Instalar Backend
echo "📋 Paso 3: Instalando Backend..."
cd backend
echo "📦 npm install..."
npm install
echo "✅ Backend instalado"
cd ..
echo ""

# Instalar IA Guardian
echo "📋 Paso 4: Instalando IA Guardian..."
cd ia-guardian
echo "🐍 Creando entorno virtual..."
python3 -m venv venv

echo "🐍 Activando entorno virtual..."
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]]; then
    source venv/Scripts/activate
else
    source venv/bin/activate
fi

echo "📦 pip install..."
pip install -r requirements.txt
echo "✅ IA Guardian instalado"
cd ..
echo ""

# Instalar Frontend
echo "📋 Paso 5: Instalando Frontend..."
cd frontend
echo "📦 npm install..."
npm install
echo "✅ Frontend instalado"
cd ..
echo ""

echo "╔════════════════════════════════════════════════════════════════════════════════════╗"
echo "║  ✅ INSTALACIÓN COMPLETADA                                                         ║"
echo "╚════════════════════════════════════════════════════════════════════════════════════╝"
echo ""
echo "🚀 Para iniciar los servicios en terminales separadas:"
echo ""
echo "Terminal 1 - Backend:"
echo "  cd backend"
echo "  npm run dev"
echo ""
echo "Terminal 2 - IA Guardian:"
echo "  cd ia-guardian"
echo "  source venv/bin/activate  # Windows: venv\\Scripts\\activate"
echo "  python main.py"
echo ""
echo "Terminal 3 - Frontend:"
echo "  cd frontend"
echo "  npm start"
echo ""
echo "📱 Luego accede a: http://localhost:3000"
echo ""
