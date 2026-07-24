# 🎯 GUÍA RÁPIDA - Real Estate Guardian

## ⚡ INICIO RÁPIDO (2 PASOS)

### Paso 1: Ejecutar Setup
```bash
chmod +x setup-best.sh
bash setup-best.sh
```
Esto tardará ~5 minutos compilando Docker.

### Paso 2: Abrir en Navegador
```
http://localhost:3000
```

---

## 🔍 VERIFICAR QUE FUNCIONA

```bash
chmod +x verify.sh
bash verify.sh
```

Este script verifica:
- ✓ Docker corriendo
- ✓ Todos los contenedores
- ✓ Puertos accesibles
- ✓ APIs respondiendo
- ✓ Funcionalidad IA Guardian

---

## 🧪 PROBAR IA GUARDIAN

1. Ir a http://localhost:3000
2. Hacer clic en "🛡️ IA Guardian"
3. Escribir un mensaje en la caja de prueba
4. Hacer clic en "Analizar Mensaje"
5. Ver resultado de análisis

**Ejemplos:**
- **Fraude:** "Transferencia urgente de 5000 soles. Envía ahora." → Score: 75
- **Extorsión:** "Si no pagas, publicaré tus fotos" → Score: 95
- **Normal:** "Me interesa la propiedad" → Score: 5

---

## 📊 URLS DE ACCESO

| Servicio | URL | Descripción |
|----------|-----|-------------|
| Frontend | http://localhost:3000 | Dashboard IA Guardian |
| Backend | http://localhost:5000 | API REST |
| IA Guardian | http://localhost:8000 | Motor de detección |
| Adminer | http://localhost:8080 | Gestor base de datos |

---

## 🔧 COMANDOS COMUNES

```bash
# Iniciar sistema
bash start.sh

# Verificar estado
bash verify.sh

# Ver logs en vivo
docker-compose logs -f

# Ver logs de un servicio
docker-compose logs -f backend
docker-compose logs -f ia-guardian

# Detener
docker-compose down

# Reiniciar
docker-compose restart

# Ejecutar tests
bash test.sh
```

---

## 🚨 SI NO FUNCIONA

### Opción 1: Limpiar y Reconstruir
```bash
docker-compose down -v
docker system prune -a
bash setup-best.sh
```

### Opción 2: Instalación Manual (Sin Docker)
```bash
chmod +x install-manual.sh
bash install-manual.sh

# Luego en 3 terminales:
cd backend && npm run dev
cd ia-guardian && python main.py
cd frontend && npm start
```

### Opción 3: Ver Soluciones Completas
```bash
cat TROUBLESHOOTING.md
```

---

## 📱 CONFIGURACIÓN WHATSAPP

**Teléfono:** +51 930 894 004

**QR Dinámico:**
- Token único por escaneo
- Código verificación (6 caracteres)
- Expira en 24 horas
- No se puede falsificar

**Webhook:** `/webhook/whatsapp`

---

## 🤖 IA GUARDIAN - DETECTORES

**1. Fraude Financiero**
- Palabras: transferencia, depósito, urgente
- Score: 60-80 → FLAG

**2. Extorsión**
- Amenazas: "si no pagas", chantaje
- Score: 80-100 → BLOCK (CRÍTICO)

**3. Phishing**
- URLs: bit.ly, tinyurl, goo.gl
- Score: 50-75 → FLAG

**4. Anomalías**
- Cuentas nuevas, mensajes en masa
- Score: 20-50 → FLAG

---

## 💡 PRÓXIMOS PASOS

1. Configurar credenciales reales de WhatsApp Business API
2. Implementar autenticación JWT
3. Conectar base de datos permanente
4. Desplegar en producción

---

**¿Problemas?** Ver `TROUBLESHOOTING.md` o ejecutar `bash verify.sh`
