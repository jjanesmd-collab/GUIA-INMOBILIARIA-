#!/bin/bash

# 🎯 START - Iniciar sistema completo

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║  🚀 INICIANDO REAL ESTATE GUARDIAN                                             ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Verificar Docker
if ! command -v docker &> /dev/null; then
    echo "✗ Docker no instalado"
    echo "Descargar desde: https://docker.com"
    exit 1
fi

echo "✓ Iniciando servicios..."
docker-compose up -d

echo ""
echo "✓ Esperando a que todo esté listo (60 segundos)..."
echo ""

for i in {60..1}; do
    printf "  Segundos restantes: $i\r"
    sleep 1
done

echo ""
echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║  ✅ SISTEMA INICIADO                                                           ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""
echo "📱 URLS:"
echo "   Frontend:    http://localhost:3000 ← ABRIR AQUÍ"
echo "   Backend:     http://localhost:5000"
echo "   IA Guardian: http://localhost:8000"
echo ""
echo "🔧 Detener con: docker-compose down"
echo ""
