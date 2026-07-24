# 🐛 GUÍA DE PROBLEMAS COMUNES

## ❌ "ERR_CONNECTION_REFUSED" en localhost:3000

### Solución 1: Verificar que Docker está corriendo

```bash
# Verificar estado de contenedores
docker-compose ps

# Debe mostrar:
# - postgres: Up
# - redis: Up  
# - ia-guardian: Up
# - backend: Up
# - frontend: Up
```

**Si alguno dice "Exit":**

```bash
# Ver logs del contenedor problemático
docker-compose logs backend
docker-compose logs ia-guardian
docker-compose logs frontend
```

### Solución 2: Reiniciar servicios

```bash
# Parar todo
docker-compose down

# Esperar 5 segundos
sleep 5

# Iniciar nuevamente
docker-compose up -d

# Esperar 30 segundos a que se levanten
sleep 30

# Verificar
docker-compose ps
```

### Solución 3: Limpiar y reconstruir

```bash
# Detener
docker-compose down -v

# Limpiar imágenes
docker system prune -a

# Reconstruir
docker-compose build --no-cache

# Iniciar
docker-compose up -d
```

---

## ❌ "Connection refused" en puerto 5000

**Posibles causas:**
- Backend no está corriendo
- Puerto 5000 está ocupado
- Falta de memoria

```bash
# Ver qué está usando el puerto 5000
# Linux/Mac:
lsof -i :5000

# Windows:
netstat -ano | findstr :5000

# Matar proceso si es necesario
kill -9 <PID>  # Linux/Mac
taskkill /PID <PID> /F  # Windows
```

---

## ❌ "Cannot connect to Docker daemon"

**Solución:**
```bash
# Iniciar Docker Desktop
# Windows/Mac: Abrir Docker Desktop desde Aplicaciones
# Linux: sudo systemctl start docker

# Verificar que está corriendo
docker ps
```

---

## ❌ "docker-compose command not found"

**Solución:**
```bash
# Instalarlo
# Windows/Mac: Viene con Docker Desktop
# Linux: sudo apt-get install docker-compose

# O usar versión nueva
docker compose up -d  # (sin guión)
```

---

## ❌ Frontend muestra "Cannot GET /"

**Soluciones:**
```bash
# 1. Verificar que npm install se completó
ls frontend/node_modules | wc -l

# 2. Reconstruir frontend
docker-compose build --no-cache frontend
docker-compose up -d frontend

# 3. Ver logs
docker-compose logs frontend
```

---

## ❌ IA Guardian responde "Connection error"

```bash
# Verificar que está corriendo
docker-compose logs ia-guardian

# Verificar puerto 8000
curl http://localhost:8000/health

# Si no responde, reconstruir
docker-compose build --no-cache ia-guardian
docker-compose up -d ia-guardian
```

---

## ✅ VERIFICAR TODO ESTÁ CORRIENDO

```bash
#!/bin/bash

echo "🔍 Verificando Backend..."
curl -s http://localhost:5000/health | jq .

echo "🔍 Verificando IA Guardian..."
curl -s http://localhost:8000/health | jq .

echo "🔍 Verificando Frontend..."
curl -s http://localhost:3000 | head -20

echo "🔍 Contenedores activos:"
docker-compose ps

echo "✅ Si todo muestra respuestas, está funcionando!"
```

---

## 🆘 ÚLTIMA OPCIÓN - Limpiar todo

```bash
# ⚠️ CUIDADO: Esto elimina TODOS los contenedores y volúmenes

docker-compose down -v
docker system prune -a
docker volume prune

# Luego reiniciar
cd GUIA-INMOBILIARIA-
docker-compose up -d

# Esperar 60 segundos
sleep 60

# Acceder a http://localhost:3000
```

---

## 📊 Verificar Logs en Tiempo Real

```bash
# Ver todos los logs
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f backend
docker-compose logs -f ia-guardian
docker-compose logs -f frontend

# Ver últimas 100 líneas
docker-compose logs --tail 100 backend
```

---

## 💾 Usar Instalación Manual (Sin Docker)

Si Docker causa muchos problemas:

```bash
# Ejecutar script de instalación manual
bash install-manual.sh

# Luego en 3 terminales:
# Terminal 1:
cd backend && npm run dev

# Terminal 2:
cd ia-guardian
source venv/bin/activate
python main.py

# Terminal 3:
cd frontend && npm start
```

---

**¿Aún con problemas?**

Deja los logs en: https://github.com/jjanesmd-collab/GUIA-INMOBILIARIA-/issues

