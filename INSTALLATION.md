# 🚀 GUÍA DE INSTALACIÓN Y PRUEBAS

## 📋 Requisitos Previos

- **Node.js** 16+ (Descargar de https://nodejs.org/)
- **Python** 3.9+ (Descargar de https://www.python.org/)
- **PostgreSQL** 12+ (Descargar de https://www.postgresql.org/)
- **Docker** (Opcional, para ejecutar con contenedores)
- **Git** (Para clonar el repositorio)

## 🎯 Instalación Rápida (Docker Compose)

La forma más fácil es usar Docker Compose:

```bash
# 1. Clonar el repositorio
git clone https://github.com/jjanesmd-collab/GUIA-INMOBILIARIA-.git
cd GUIA-INMOBILIARIA-

# 2. Ejecutar con Docker Compose
docker-compose up -d

# 3. Esperar a que todos los servicios estén listos (2-3 minutos)
docker-compose logs -f
```

**URLs de acceso después de Docker Compose:**
- Frontend: http://localhost:3000
- Backend: http://localhost:5000
- IA Guardian API: http://localhost:8000
- Adminer (Base de datos): http://localhost:8080

---

## 🛠️ Instalación Manual (Sin Docker)

### Paso 1: Configurar Base de Datos

```bash
# Crear base de datos PostgreSQL
psql -U postgres

CREATE DATABASE real_estate_guardian;
CREATE USER guardian WITH PASSWORD 'guardian123';
ALTER ROLE guardian SET client_encoding TO 'utf8';
ALTER ROLE guardian SET default_transaction_isolation TO 'read committed';
ALTER ROLE guardian SET default_transaction_deferrable TO on;
ALTER ROLE guardian SET timezone TO 'UTC';
GRANT ALL PRIVILEGES ON DATABASE real_estate_guardian TO guardian;
\q
```

### Paso 2: Configurar Backend (Node.js)

```bash
# Entrar al directorio del backend
cd backend

# Instalar dependencias
npm install

# Copiar archivo de configuración
cp .env.example .env

# Editar .env con tu configuración (IMPORTANTE)
# nano .env
# - Cambiar DB_HOST, DB_USER, DB_PASSWORD
# - Agregar WHATSAPP_PHONE_NUMBER: +51930894004
# - Agregar tokens de WhatsApp Business API

# Iniciar en modo desarrollo
npm run dev

# El backend estará disponible en http://localhost:5000
```

### Paso 3: Configurar IA Guardian (Python)

En una nueva terminal:

```bash
# Entrar al directorio de IA Guardian
cd ia-guardian

# Crear entorno virtual
python -m venv venv

# Activar entorno virtual
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

# Instalar dependencias
pip install -r requirements.txt

# Copiar configuración
cp .env.example .env

# Ejecutar IA Guardian
python main.py

# El API estará disponible en http://localhost:8000
```

### Paso 4: Configurar Frontend (React)

En una nueva terminal:

```bash
# Entrar al directorio del frontend
cd frontend

# Instalar dependencias
npm install

# Iniciar en modo desarrollo
npm start

# El frontend se abrirá en http://localhost:3000
```

---

## 🧪 Pruebas del Sistema

### Test 1: Verificar Health Check

```bash
# Backend
curl http://localhost:5000/health

# IA Guardian
curl http://localhost:8000/health
```

### Test 2: Generar QR Code

```bash
curl -X POST http://localhost:5000/api/whatsapp/generate-qr \
  -H "Content-Type: application/json" \
  -d '{
    "agentId": "agent_123",
    "propertyId": "prop_456"
  }'
```

**Respuesta esperada:**
```json
{
  "qr": "data:image/png;base64,...",
  "verificationCode": "ABC123",
  "token": "hextoken...",
  "expiresIn": "24 horas"
}
```

### Test 3: Analizar Mensaje (Fraude)

```bash
curl -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Hola, necesito transferencia urgente de 5000 soles para asegurar la propiedad. Envía ahora a esta cuenta: 12345678",
    "sender": {
      "id": "+51930894004",
      "account_age_days": 5,
      "message_count_today": 10
    }
  }'
```

**Respuesta esperada:**
```json
{
  "risk_score": 75,
  "risk_level": "HIGH",
  "alerts": [
    {
      "type": "FRAUD_ALERT",
      "severity": "HIGH",
      "message": "⚠️ Posible intento de fraude financiero",
      "confidence": 0.75
    }
  ],
  "action": {
    "type": "FLAG",
    "description": "Mensaje marcado como sospechoso"
  }
}
```

### Test 4: Analizar Mensaje (Extorsión)

```bash
curl -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Si no pagas 10,000 soles en 24 horas, publicaré fotos de tu propiedad. Tienes 1 hora.",
    "sender": {
      "id": "+51930894004",
      "account_age_days": 2,
      "message_count_today": 50
    }
  }'
```

**Respuesta esperada:**
```json
{
  "risk_score": 95,
  "risk_level": "CRITICAL",
  "alerts": [
    {
      "type": "EXTORTION_ALERT",
      "severity": "CRITICAL",
      "message": "🚨 ALERTA: Posible intento de extorsión",
      "confidence": 0.95
    },
    {
      "type": "ANOMALY_ALERT",
      "severity": "MEDIUM",
      "message": "⚠️ Comportamiento inusual detectado",
      "confidence": 0.55
    }
  ],
  "action": {
    "type": "BLOCK",
    "description": "Mensaje bloqueado automáticamente"
  }
}
```

### Test 5: Analizar Mensaje (Phishing)

```bash
curl -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Verifica tu identidad aquí: bit.ly/fake-verification. Descarga el archivo: http://goo.gl/document",
    "sender": {
      "id": "+51930894004",
      "account_age_days": 1,
      "message_count_today": 5
    }
  }'
```

**Respuesta esperada:**
```json
{
  "risk_score": 70,
  "risk_level": "HIGH",
  "alerts": [
    {
      "type": "PHISHING_ALERT",
      "severity": "HIGH",
      "message": "⚠️ Posible intento de phishing",
      "confidence": 0.7
    },
    {
      "type": "ANOMALY_ALERT",
      "severity": "MEDIUM",
      "message": "⚠️ Comportamiento inusual detectado",
      "confidence": 0.45
    }
  ],
  "action": {
    "type": "FLAG",
    "description": "Mensaje marcado como sospechoso"
  }
}
```

### Test 6: Mensaje Seguro

```bash
curl -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Hola, me interesa conocer más sobre la propiedad. ¿Puedo agendar una cita?",
    "sender": {
      "id": "+51930894004",
      "account_age_days": 30,
      "message_count_today": 2
    }
  }'
```

**Respuesta esperada:**
```json
{
  "risk_score": 5,
  "risk_level": "LOW",
  "alerts": [],
  "action": {
    "type": "ALLOW",
    "description": "Mensaje permitido"
  }
}
```

---

## 🎨 Pruebas en Frontend

### Acceder al Dashboard

1. Abrir http://localhost:3000
2. Hacer clic en "🛡️ IA Guardian"
3. Verás el Dashboard con:
   - Estadísticas en tiempo real
   - Sección de prueba de IA Guardian
   - Alertas activas
   - Contactos bloqueados

### Probar IA Guardian en el Frontend

1. En la sección "🧪 Prueba IA Guardian", escribir un mensaje
2. Hacer clic en "Analizar Mensaje"
3. Ver resultados en tiempo real

**Ejemplos para copiar y pegar:**

**Fraude:**
```
Necesito transferencia urgente de 5000 soles para asegurar la propiedad. Envía ahora.
```

**Extorsión:**
```
Si no pagas 10,000 soles en 24 horas, publicaré fotos de tu propiedad. Tienes 1 hora.
```

**Phishing:**
```
Verifica tu identidad aquí: bit.ly/fake-verification. Descarga el documento: http://goo.gl/document
```

**Mensaje Normal:**
```
Hola, me interesa conocer más sobre la propiedad. ¿Puedo agendar una cita?
```

---

## 🧬 Ejecutar Tests Automáticos

### Tests IA Guardian (Python)

```bash
cd ia-guardian
pytest tests/test_detectors.py -v
```

**Salida esperada:**
```
tests/test_detectors.py::test_fraud_detection PASSED
tests/test_detectors.py::test_extortion_detection PASSED
tests/test_detectors.py::test_phishing_detection PASSED
tests/test_detectors.py::test_anomaly_detection PASSED

===================== 4 passed in 0.05s =====================
```

---

## 📊 Matriz de Riesgos Esperada

| Escenario | Mensaje | Risk Score | Level | Acción |
|-----------|---------|-----------|-------|--------|
| **Fraude** | "Transferencia urgente de 5000 soles" | 60-80 | HIGH | FLAG |
| **Extorsión** | "Si no pagas, publicaré tus fotos" | 80-100 | CRITICAL | BLOCK |
| **Phishing** | "Verifica en bit.ly/fake" | 50-75 | HIGH | FLAG |
| **Normal** | "Me interesa la propiedad" | 0-40 | LOW/SAFE | ALLOW |

---

## 🔧 Configuración de WhatsApp Business

### Obtener Credenciales

1. Ir a https://developers.facebook.com/
2. Crear una aplicación de negocios
3. Agregar producto "WhatsApp Business API"
4. Generar token de acceso
5. Obtener Phone Number ID

### Configurar en .env

```bash
# backend/.env
WHATSAPP_PHONE_NUMBER=+51930894004
WHATSAPP_PHONE_NUMBER_ID=930894004
WHATSAPP_BUSINESS_ACCOUNT_ID=your_account_id
WHATSAPP_ACCESS_TOKEN=your_access_token
WHATSAPP_VERIFY_TOKEN=your_verify_token
```

---

## 📱 Webhook WhatsApp

Configurar webhook en Meta App:

```
URL: https://your-domain.com/webhook/whatsapp
Verify Token: (el que definiste en .env)
```

---

## 🐛 Troubleshooting

### Error: "Cannot GET /health"
- Asegúrate que el backend esté corriendo en puerto 5000
- Verifica que no haya otro proceso usando ese puerto

### Error: "Connection refused to IA Guardian"
- Asegúrate que IA Guardian esté corriendo en puerto 8000
- Verifica la variable IA_GUARDIAN_API_URL en .env

### Error: "No module named 'fastapi'"
- Activa el entorno virtual: `source venv/bin/activate`
- Reinstala dependencias: `pip install -r requirements.txt`

### Frontend no se conecta al Backend
- Verifica CORS_ORIGIN en backend/.env
- Asegúrate que backend esté en http://localhost:5000

---

## 📞 Soporte

- **WhatsApp:** +51 930 894 004
- **Email:** soporte@realestateguardian.com
- **Issues:** https://github.com/jjanesmd-collab/GUIA-INMOBILIARIA-/issues

---

**Versión:** 1.0.0-beta
**Última actualización:** 2026-07-24
