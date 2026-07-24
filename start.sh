#!/bin/bash

# 🚀 QUICK START - Real Estate Guardian

echo ""
echo "╔═════════════════════════════════════════════════════════════╗"
echo "║  🏠 REAL ESTATE GUARDIAN - IA ANTI-FRAUDE SYSTEM           ║"
echo "║  📱 WhatsApp Business QR Integration + Fraud Detection      ║"
echo "║  ☎️  Teléfono: +51 930 894 004                              ║"
echo "╚═════════════════════════════════════════════════════════════╝"
echo ""

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado. Descargar de https://docker.com"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose no está instalado."
    exit 1
fi

echo "✅ Docker está instalado"
echo ""

# Build & Start
echo "🔨 Construyendo contenedores..."
docker-compose build

echo ""
echo "🚀 Iniciando servicios..."
docker-compose up -d

echo ""
echo "⏳ Esperando que los servicios estén listos..."
sleep 10

echo ""
echo "╔═════════════════════════════════════════════════════════════╗"
echo "║  ✅ SISTEMA INICIALIZADO CORRECTAMENTE                      ║"
echo "╚═════════════════════════════════════════════════════════════╝"
echo ""
echo "📍 URLs de acceso:"
echo "   🌐 Frontend:        http://localhost:3000"
echo "   🔌 Backend:         http://localhost:5000"
echo "   🤖 IA Guardian:     http://localhost:8000"
echo "   📊 Base de Datos:   http://localhost:8080 (Adminer)"
echo ""
echo "🧪 Para probar:"
echo "   curl http://localhost:5000/health"
echo "   curl http://localhost:8000/health"
echo ""
echo "📖 Ver documentación:"
echo "   cat INSTALLATION.md"
echo "   cat API_DOCUMENTATION.md"
echo ""
echo "🛑 Para detener:"
echo "   docker-compose down"
echo ""
echo "📱 WhatsApp: +51 930 894 004"
echo ""
