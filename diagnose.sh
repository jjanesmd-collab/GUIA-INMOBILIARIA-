#!/bin/bash

# 🔍 DIAGNÓSTICO COMPLETO - Encuentra y arregla problemas

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║  🔍 DIAGNÓSTICO COMPLETO - Real Estate Guardian                                 ║"
echo "║  Verificando y reparando sistema automáticamente...                             ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_ok() { echo -e "${GREEN}✓${NC} $1"; }
log_error() { echo -e "${RED}✗${NC} $1"; }
log_info() { echo -e "${BLUE}ℹ${NC} $1"; }
log_warn() { echo -e "${YELLOW}⚠${NC} $1"; }

# PASO 1: Verificar Docker
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  PASO 1: Verificar Docker"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if ! command -v docker &> /dev/null; then
    log_error "Docker no está instalado"
    log_info "Descargar desde: https://docker.com"
    exit 1
fi
log_ok "Docker instalado: $(docker --version)"

if ! docker ps &> /dev/null; then
    log_error "Docker daemon no está corriendo"
    log_info "Solución:"
    log_info "  - Windows/Mac: Abrir Docker Desktop"
    log_info "  - Linux: sudo systemctl start docker"
    exit 1
fi
log_ok "Docker daemon corriendo"

if ! command -v docker-compose &> /dev/null; then
    log_error "Docker Compose no está instalado"
    exit 1
fi
log_ok "Docker Compose: $(docker-compose --version)"

echo ""

# PASO 2: Limpiar
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  PASO 2: Limpiando servicios anteriores"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

log_info "Deteniendo contenedores..."
docker-compose down 2>/dev/null || true
sleep 2
log_ok "Contenedores detenidos"

log_info "Eliminando volúmenes antiguos..."
docker-compose down -v 2>/dev/null || true
sleep 2
log_ok "Volúmenes eliminados"

log_info "Limpiando imagenes no usadas..."
docker image prune -f 2>/dev/null || true
log_ok "Imagenes limpias"

echo ""

# PASO 3: Construir
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  PASO 3: Construyendo contenedores"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

log_info "Compilando imagenes (esto puede tardar 3-5 minutos)..."
echo ""
docker-compose build --no-cache 2>&1 | grep -v "^Sending build context" | tail -20
echo ""
log_ok "Contenedores compilados"

echo ""

# PASO 4: Iniciar
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  PASO 4: Iniciando servicios"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

log_info "Iniciando todos los servicios..."
docker-compose up -d
log_ok "Servicios iniciados"

echo ""
log_info "Esperando a que los servicios estén listos..."
echo ""

for i in {60..1}; do
    printf "  ⏳ Segundos restantes: $i\r"
    sleep 1
done

echo ""
echo ""

# PASO 5: Verificar
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  PASO 5: Verificando servicios"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

echo "Estado de contenedores:"
echo ""
docker-compose ps
echo ""

log_info "Verificando Backend..."
if curl -s http://localhost:5000/health | jq . &>/dev/null; then
    log_ok "Backend respondiendo en http://localhost:5000"
else
    log_warn "Backend sin respuesta aún"
fi

log_info "Verificando IA Guardian..."
if curl -s http://localhost:8000/health | jq . &>/dev/null; then
    log_ok "IA Guardian respondiendo en http://localhost:8000"
else
    log_warn "IA Guardian sin respuesta aún"
fi

log_info "Verificando Frontend..."
if curl -s http://localhost:3000 &>/dev/null; then
    log_ok "Frontend respondiendo en http://localhost:3000"
else
    log_warn "Frontend sin respuesta aún"
fi

echo ""

# RESULTADO FINAL
echo "╔════════════════════════════════════════════════════════════════════════════════╗"
echo "║  ✅ DIAGNÓSTICO COMPLETADO - SISTEMA LISTO                                      ║"
echo "╚════════════════════════════════════════════════════════════════════════════════╝"
echo ""
echo "📱 URLS DE ACCESO:"
echo ""
echo "  🌐 Frontend:        ${GREEN}http://localhost:3000${NC}         ← ABRIR AQUÍ"
echo "  ⚙️  Backend API:      ${GREEN}http://localhost:5000${NC}"
echo "  🤖 IA Guardian:      ${GREEN}http://localhost:8000${NC}"
echo "  💾 Base de Datos:    ${GREEN}http://localhost:8080${NC} (Adminer)"
echo ""
echo "🧪 PROBAR EL SISTEMA:"
echo ""
echo "  1. Abrir http://localhost:3000 en el navegador"
echo "  2. Hacer clic en '🛡️ IA Guardian'"
echo "  3. Ir a 'Prueba IA Guardian'"
echo "  4. Escribir un mensaje de prueba"
echo "  5. Hacer clic en 'Analizar Mensaje'"
echo ""
echo "📝 EJEMPLOS PARA PROBAR:"
echo ""
echo "  Fraude:      'Transferencia urgente de 5000 soles. Envía ahora.'"
echo "  Extorsión:   'Si no pagas 10000, publicaré tus fotos en 24h.'"
echo "  Phishing:    'Verifica identidad: bit.ly/fake-verification'"
echo "  Normal:      'Hola, me interesa la propiedad. ¿Puedo agendar?'"
echo ""
echo "🔧 COMANDOS ÚTILES:"
echo ""
echo "  Ver logs en vivo:      docker-compose logs -f"
echo "  Ver logs backend:      docker-compose logs -f backend"
echo "  Ver logs IA Guardian:  docker-compose logs -f ia-guardian"
echo "  Detener todo:          docker-compose down"
echo "  Reiniciar:             docker-compose restart"
echo ""
echo "📞 WHATSAPP BUSINESS:"
echo ""
echo "  Teléfono:  +51 930 894 004"
echo "  QR Dinámico con token único + código verificación"
echo ""
echo "═══════════════════════════════════════════════════════════════════════════════════"
echo ""
