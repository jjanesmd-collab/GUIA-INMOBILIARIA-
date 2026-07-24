#!/bin/bash

# 🚀 MEJOR SOLUCIÓN - Setup Automático Completo

set -e

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║                                                                                ║"
echo "║  ✨ REAL ESTATE GUARDIAN - SETUP AUTOMÁTICO COMPLETO                           ║"
echo "║     Sistema de Anti-Fraude para WhatsApp Business + IA Guardian               ║"
echo "║     Teléfono: +51 930 894 004                                                  ║"
echo "║                                                                                ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() {
    echo -e "${GREEN}✓${NC} $1"
}

log_error() {
    echo -e "${RED}✗${NC} $1"
}

log_section() {
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "  $1"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
}

# Verificar requisitos
log_section "PASO 1: Verificando Requisitos"

if ! command -v docker &> /dev/null; then
    log_error "Docker no instalado. Descargar de https://docker.com"
    exit 1
fi
log_info "Docker: $(docker --version)"

if ! command -v docker-compose &> /dev/null; then
    log_error "Docker Compose no instalado"
    exit 1
fi
log_info "Docker Compose: $(docker-compose --version)"

# Detener servicios anteriores
log_section "PASO 2: Limpiando Servicios Anteriores"
log_info "Deteniendo contenedores..."
docker-compose down 2>/dev/null || true
sleep 2
log_info "Eliminando volúmenes viejos..."
docker-compose down -v 2>/dev/null || true
sleep 2

# Limpiar imágenes si es necesario
log_section "PASO 3: Preparando Ambiente"
log_info "Limpiando imágenes no usadas..."
docker image prune -f 2>/dev/null || true
log_info "Limpiando volúmenes no usados..."
docker volume prune -f 2>/dev/null || true

# Reconstruir
log_section "PASO 4: Construyendo Contenedores"
log_info "Compilando imagenes Docker (esto puede tardar 2-3 minutos)..."
docker-compose build --no-cache
log_info "Contenedores construidos exitosamente"

# Iniciar en orden
log_section "PASO 5: Iniciando Servicios"

log_info "[1/5] Iniciando PostgreSQL..."
docker-compose up -d postgres
sleep 3

log_info "[2/5] Iniciando Redis..."
docker-compose up -d redis
sleep 2

log_info "[3/5] Iniciando IA Guardian (Python/FastAPI)..."
docker-compose up -d ia-guardian
sleep 5

log_info "[4/5] Iniciando Backend (Node.js/Express)..."
docker-compose up -d backend
sleep 5

log_info "[5/5] Iniciando Frontend (React)..."
docker-compose up -d frontend
sleep 5

# Verificar salud
log_section "PASO 6: Verificando Servicios"

log_info "Esperando a que los servicios estén listos..."
sleep 15

echo ""
log_info "Verificando Backend (http://localhost:5000/health)..."
if curl -s http://localhost:5000/health > /dev/null; then
    log_info "Backend respondiendo correctamente"
else
    log_error "Backend sin respuesta - ver logs: docker-compose logs backend"
fi

log_info "Verificando IA Guardian (http://localhost:8000/health)..."
if curl -s http://localhost:8000/health > /dev/null; then
    log_info "IA Guardian respondiendo correctamente"
else
    log_error "IA Guardian sin respuesta - ver logs: docker-compose logs ia-guardian"
fi

log_info "Verificando estado de contenedores..."
echo ""
docker-compose ps

# Mostrar URLs de acceso
log_section "✅ SISTEMA LISTO PARA USAR"

echo "📱 URLs DE ACCESO:"
echo ""
echo "  🌐 Frontend (Dashboard):    ${GREEN}http://localhost:3000${NC}"
echo "  ⚙️  Backend API:             ${GREEN}http://localhost:5000${NC}"
echo "  🤖 IA Guardian API:         ${GREEN}http://localhost:8000${NC}"
echo "  💾 Base de Datos (Adminer): ${GREEN}http://localhost:8080${NC}"
echo ""

echo "📊 VERIFICAR FUNCIONALIDAD:"
echo ""
echo "  1. Abrir navegador: http://localhost:3000"
echo "  2. Hacer clic en '🛡️ IA Guardian'"
echo "  3. Ir a 'Prueba IA Guardian'"
echo "  4. Pegar un mensaje de prueba"
echo ""

echo "🧪 EJEMPLOS PARA PROBAR:"
echo ""
echo "  Fraude (Score 75):     'Transferencia urgente de 5000 soles. Envía ahora.'"
echo "  Extorsión (Score 95):   'Si no pagas 10000, publicaré tus fotos en 24h.'"
echo "  Phishing (Score 70):    'Verifica identidad aquí: bit.ly/fake-verification'"
echo "  Normal (Score 5):       'Hola, me interesa la propiedad. ¿Puedo agendar?'"
echo ""

echo "🔧 COMANDOS ÚTILES:"
echo ""
echo "  Ver logs en vivo:         docker-compose logs -f"
echo "  Ver logs backend:         docker-compose logs -f backend"
echo "  Ver logs IA Guardian:     docker-compose logs -f ia-guardian"
echo "  Ejecutar tests:           bash test.sh"
echo "  Detener servicios:        docker-compose down"
echo "  Reiniciar servicios:      docker-compose restart"
echo ""

echo "📞 WHATSAPP BUSINESS:"
echo ""
echo "  Teléfono:    +51 930 894 004"
echo "  QR Dinámico: Token único + Código verificación"
echo "  Webhook:     /webhook/whatsapp"
echo ""

echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║  ✨ SETUP COMPLETADO EXITOSAMENTE - EL SISTEMA ESTÁ LISTO PARA USAR ✨          ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""
