#!/bin/bash

# 🆘 TROUBLESHOOTING - Verificar y reparar servicios

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════════╗"
echo "║  🔧 TROUBLESHOOTING - REAL ESTATE GUARDIAN                                         ║"
echo "║  Verificando servicios y resolviendo problemas...                                  ║"
echo "╚════════════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Verificar Docker
echo "📋 Paso 1: Verificando Docker..."
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado"
    echo "Descargar desde: https://docker.com"
    exit 1
fi
echo "✅ Docker instalado"
docker --version
echo ""

# Verificar Docker Compose
echo "📋 Paso 2: Verificando Docker Compose..."
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose no está instalado"
    exit 1
fi
echo "✅ Docker Compose instalado"
docker-compose --version
echo ""

# Detener contenedores existentes
echo "📋 Paso 3: Limpiando servicios anteriores..."
echo "⏹️  Deteniendo contenedores..."
docker-compose down 2>/dev/null
sleep 2
echo "✅ Servicios detenidos"
echo ""

# Eliminar volúmenes antiguos (opcional)
echo "📋 Paso 4: Limpiando volúmenes..."
docker-compose down -v 2>/dev/null
sleep 2
echo "✅ Volúmenes eliminados"
echo ""

# Rebuild
echo "📋 Paso 5: Reconstruyendo contenedores..."
echo "🔨 Compilando Docker images..."
docker-compose build --no-cache
echo "✅ Contenedores reconstruidos"
echo ""

# Start
echo "📋 Paso 6: Iniciando servicios..."
echo "🚀 Iniciando postgres..."
docker-compose up -d postgres
sleep 5
echo "✅ PostgreSQL iniciado"

echo "🚀 Iniciando redis..."
docker-compose up -d redis
sleep 3
echo "✅ Redis iniciado"

echo "🚀 Iniciando IA Guardian..."
docker-compose up -d ia-guardian
sleep 5
echo "✅ IA Guardian iniciado"

echo "🚀 Iniciando backend..."
docker-compose up -d backend
sleep 5
echo "✅ Backend iniciado"

echo "🚀 Iniciando frontend..."
docker-compose up -d frontend
sleep 5
echo "✅ Frontend iniciado"

echo ""
echo "📋 Paso 7: Verificando salud de servicios..."
sleep 10

echo ""
echo "🔍 Verificando Backend (localhost:5000)..."
curl -s http://localhost:5000/health | jq . && echo "✅ Backend OK" || echo "❌ Backend sin respuesta"

echo ""
echo "🔍 Verificando IA Guardian (localhost:8000)..."
curl -s http://localhost:8000/health | jq . && echo "✅ IA Guardian OK" || echo "❌ IA Guardian sin respuesta"

echo ""
echo "╔════════════════════════════════════════════════════════════════════════════════════╗"
echo "║  ✅ SERVICIOS INICIADOS                                                            ║"
echo "╚════════════════════════════════════════════════════════════════════════════════════╝"
echo ""
echo "📱 URLs de acceso:"
echo "   🖥️  Frontend:        http://localhost:3000"
echo "   ⚙️  Backend:         http://localhost:5000"
echo "   🤖 IA Guardian:     http://localhost:8000"
echo "   📊 Base de Datos:   http://localhost:8080 (Adminer)"
echo ""
echo "📋 Comandos útiles:"
echo "   Ver logs:           docker-compose logs -f"
echo "   Ver logs backend:   docker-compose logs -f backend"
echo "   Ver logs IA:        docker-compose logs -f ia-guardian"
echo "   Detener:            docker-compose down"
echo "   Status:             docker-compose ps"
echo ""
echo "🆘 Si aún tiene problemas:"
echo "   1. docker-compose down"
echo "   2. docker system prune -a"
echo "   3. Ejecutar este script de nuevo"
echo ""
