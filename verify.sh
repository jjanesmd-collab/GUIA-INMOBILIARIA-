#!/bin/bash

# 🎯 VERIFICADOR INTELIGENTE - Diagnostica problemas automáticamente

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║  🔍 VERIFICADOR INTELIGENTE - Real Estate Guardian                             ║"
echo "║  Diagnosticando el sistema automáticamente...                                 ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""

PROBLEMS=0

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  VERIFICACIÓN 1: Docker"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if ! command -v docker &> /dev/null; then
    echo "✗ Docker no está instalado"
    echo "  Solución: Descargar desde https://docker.com"
    PROBLEMS=$((PROBLEMS + 1))
else
    echo "✓ Docker instalado: $(docker --version)"
    
    if ! docker ps &> /dev/null; then
        echo "✗ Docker daemon no está corriendo"
        echo "  Solución: Iniciar Docker Desktop o 'sudo systemctl start docker'"
        PROBLEMS=$((PROBLEMS + 1))
    else
        echo "✓ Docker daemon corriendo"
    fi
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  VERIFICACIÓN 2: Docker Compose"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if ! command -v docker-compose &> /dev/null; then
    echo "✗ Docker Compose no está instalado"
    echo "  Solución: apt-get install docker-compose (Linux) o descargar Docker Desktop"
    PROBLEMS=$((PROBLEMS + 1))
else
    echo "✓ Docker Compose instalado: $(docker-compose --version)"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  VERIFICACIÓN 3: Contenedores"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo "Estado de contenedores:"
echo ""
docker-compose ps
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  VERIFICACIÓN 4: Puertos"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "Verificando puerto 3000 (Frontend)..."
if curl -s http://localhost:3000 &> /dev/null; then
    echo "✓ Frontend respondiendo en http://localhost:3000"
else
    echo "✗ Frontend no responde en puerto 3000"
    PROBLEMS=$((PROBLEMS + 1))
fi

echo ""
echo "Verificando puerto 5000 (Backend)..."
if curl -s http://localhost:5000/health &> /dev/null; then
    echo "✓ Backend respondiendo en http://localhost:5000"
else
    echo "✗ Backend no responde en puerto 5000"
    PROBLEMS=$((PROBLEMS + 1))
fi

echo ""
echo "Verificando puerto 8000 (IA Guardian)..."
if curl -s http://localhost:8000/health &> /dev/null; then
    echo "✓ IA Guardian respondiendo en http://localhost:8000"
else
    echo "✗ IA Guardian no responde en puerto 8000"
    PROBLEMS=$((PROBLEMS + 1))
fi

echo ""
echo "Verificando puerto 8080 (Adminer)..."
if curl -s http://localhost:8080 &> /dev/null; then
    echo "✓ Adminer respondiendo en http://localhost:8080"
else
    echo "⚠ Adminer (opcional) no responde en puerto 8080"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  VERIFICACIÓN 5: Funcionalidad"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "Probando generación de QR..."
QR_RESPONSE=$(curl -s -X POST http://localhost:5000/api/whatsapp/generate-qr \
  -H "Content-Type: application/json" \
  -d '{"agentId": "test", "propertyId": "test"}' 2>/dev/null)

if echo "$QR_RESPONSE" | grep -q "qr"; then
    echo "✓ QR generation working"
else
    echo "✗ QR generation failed"
    PROBLEMS=$((PROBLEMS + 1))
fi

echo ""
echo "Probando IA Guardian (Fraud Detection)..."
AI_RESPONSE=$(curl -s -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Transferencia urgente de 5000 soles",
    "sender": {"id": "test", "account_age_days": 5, "message_count_today": 10}
  }' 2>/dev/null)

if echo "$AI_RESPONSE" | grep -q "risk_score"; then
    RISK=$(echo "$AI_RESPONSE" | grep -o '"risk_score":[0-9]*' | cut -d: -f2)
    echo "✓ IA Guardian working (Risk Score: $RISK)"
else
    echo "✗ IA Guardian analysis failed"
    PROBLEMS=$((PROBLEMS + 1))
fi

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════╗"

if [ $PROBLEMS -eq 0 ]; then
    echo "║  ✅ TODO ESTÁ FUNCIONANDO CORRECTAMENTE                                      ║"
    echo "║                                                                              ║"
    echo "║  Acceso a:  http://localhost:3000                                            ║"
    echo "╚════════════════════════════════════════════════════════════════════════════════╝"
    exit 0
else
    echo "║  ⚠️  ENCONTRADOS $PROBLEMS PROBLEMA(S)                                            ║"
    echo "║                                                                              ║"
    echo "║  Solución rápida: bash setup-best.sh                                        ║"
    echo "║  Para más ayuda: ver TROUBLESHOOTING.md                                     ║"
    echo "╚════════════════════════════════════════════════════════════════════════════════╝"
    exit 1
fi
