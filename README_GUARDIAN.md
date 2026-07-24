# 🏠 Real Estate Guardian - Red Social Inmobiliaria + IA Anti-Fraude

## 📋 Descripción

Red social para bienes raíces con integración WhatsApp Business y sistema IA Guardian para detectar y bloquear fraudes, extorsiones e intentos de estafa en tiempo real.

**Teléfono WhatsApp Business:** `+51930894004`

## 🎯 Características Principales

✅ **Red Social Inmobiliaria**
- Perfiles de agentes/corredores
- Publicación de propiedades
- Feed social con comentarios y likes
- Grupos por vecindarios
- Sistema de búsqueda avanzada

✅ **WhatsApp Business QR Integration**
- QR dinámico y verificable por propiedad/agente
- Tokens únicos con expiración (24h)
- Verificación de código + token
- Imposible falsificar

✅ **IA Guardian - Anti-Fraude en Tiempo Real**
- Detector de fraude financiero
- Detector de extorsión y amenazas
- Detector de phishing
- Análisis de comportamiento anómalo
- Scoring de riesgo (0-100)
- Bloqueo automático de mensajes críticos
- Alertas en tiempo real

## 🏗️ Arquitectura

```
frontend/                   # React + TypeScript
├── components/
├── pages/
└── utils/

backend/                    # Node.js + Express
├── routes/
├── controllers/
├── middleware/
├── models/
└── services/

ia-guardian/                # Python + FastAPI
├── models/
├── detectors/
├── utils/
└── tests/

whatsapp-service/           # WhatsApp Business API Integration
├── webhooks/
├── qr-generator/
└── message-handler/

docker/                     # Docker Compose
└── docker-compose.yml

database/                   # Schemas
└── migrations/
```

## 🚀 Instalación Rápida

### Prerrequisitos
- Node.js 16+
- Python 3.9+
- PostgreSQL
- Docker (opcional)
- WhatsApp Business API Token

### 1. Clonar el repositorio
```bash
git clone https://github.com/jjanesmd-collab/GUIA-INMOBILIARIA-.git
cd GUIA-INMOBILIARIA-
```

### 2. Configurar Backend
```bash
cd backend
npm install
cp .env.example .env
# Editar .env con credenciales
npm run dev
```

### 3. Configurar IA Guardian
```bash
cd ia-guardian
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
python main.py
```

### 4. Configurar Frontend
```bash
cd frontend
npm install
npm start
```

### 5. Docker Compose (Alternativa)
```bash
docker-compose up -d
```

## 📱 Configuración WhatsApp Business

### 1. Obtener Token de WhatsApp Business API
1. Ir a https://developers.facebook.com/
2. Crear aplicación de negocios
3. Configurar WhatsApp Business API
4. Generar token de acceso

### 2. Configurar Webhooks
```bash
POST /webhook/whatsapp
Headers: Authorization: Bearer {YOUR_TOKEN}
```

### 3. Configurar .env
```
WHATSAPP_PHONE_NUMBER_ID=930894004
WHATSAPP_BUSINESS_ACCOUNT_ID=your_account_id
WHATSAPP_ACCESS_TOKEN=your_access_token
WHATSAPP_VERIFY_TOKEN=your_verify_token
```

## 🔐 IA Guardian - Cómo Funciona

### Flujo de Análisis
```
Mensaje WhatsApp
    ↓
Webhook Backend
    ↓
IA Guardian (Python FastAPI)
    ├─ Detector de Fraude (60-80 risk)
    ├─ Detector de Extorsión (80-100 risk) ⚠️ CRÍTICO
    ├─ Detector de Phishing (50-75 risk)
    ├─ Análisis Comportamental
    └─ Scoring de Riesgo (0-100)
    ↓
Acción Automática
├─ ALLOW (0-40): Mensaje permitido
├─ FLAG (40-60): Marcado como sospechoso
├─ REVIEW (60-80): Requiere revisión humana
└─ BLOCK (80-100): Bloqueado automáticamente
    ↓
Alerta Agente + Log Auditoría
```

### Ejemplos de Detección

**Fraude Financiero** (Score: 75)
```
"Hola, necesito transferencia urgente de 5000 soles para asegurar la propiedad. 
Envía a esta cuenta: ..."
```
→ ⚠️ FLAG: Posible intento de fraude

**Extorsión** (Score: 95)
```
"Si no pagas 10,000 soles en 24 horas, publicaré fotos de tu propiedad. 
Cuentas con 1 hora."
```
→ 🚨 BLOCK: ALERTA CRÍTICA - Extorsión detectada

**Phishing** (Score: 70)
```
"Verifica tu identidad aquí: bit.ly/fake-verification
Descarga el documento: [link acortado]"
```
→ ⚠️ FLAG: Posible intento de phishing

## 📊 Dashboard IA Guardian

Acceso: `http://localhost:3000/dashboard/guardian`

**Funcionalidades:**
- Estadísticas en tiempo real
- Alertas activas
- Contactos bloqueados
- Historial de análisis
- Exportar reportes
- Whitelist/Blacklist manual

## 🧪 Tests

### Tests Backend
```bash
cd backend
npm test
```

### Tests IA Guardian
```bash
cd ia-guardian
pytest tests/
```

### Tests de Integración
```bash
npm run test:integration
```

## 📚 Documentación de APIs

### WhatsApp Webhook
```
POST /api/webhook/whatsapp
Body: {
  "object": "whatsapp_business_account",
  "entry": [...]
}
```

### Generar QR Code
```
POST /api/whatsapp/generate-qr
Body: {
  "agentId": "agent_123",
  "propertyId": "prop_456"
}
Response: {
  "qr": "data:image/png;base64,...",
  "verificationCode": "ABC123",
  "expiresIn": "24 horas"
}
```

### Analizar Mensaje
```
POST /api/ai/analyze-message
Body: {
  "message": "Texto del mensaje",
  "sender": {
    "id": "sender_phone",
    "account_age_days": 5,
    "message_count_today": 10
  }
}
Response: {
  "risk_score": 75,
  "risk_level": "HIGH",
  "alerts": [...],
  "action": "FLAG"
}
```

## 🔗 URLs de Desarrollo

- Backend: `http://localhost:5000`
- Frontend: `http://localhost:3000`
- IA Guardian API: `http://localhost:8000`
- Dashboard: `http://localhost:3000/dashboard`
- Documentación API: `http://localhost:5000/docs`

## 📞 Configuración del Número

**Teléfono WhatsApp Business:** +51 930 894 004

**Configurar en .env:**
```
WHATSAPP_PHONE_NUMBER=+51930894004
WHATSAPP_COUNTRY_CODE=51
WHATSAPP_AREA_CODE=930894004
```

## 🚨 Matriz de Riesgos

| Escenario | Indicadores | Risk Score | Acción |
|-----------|-------------|-----------|--------|
| Fraude Financiero | Transferencia urgente, Links cortos | 60-80 | FLAG/REVIEW |
| Extorsión | Amenazas, "Si no pagas" | 80-100 | BLOCK/ALERT |
| Phishing | URLs sospechosas, Verificar identidad | 50-75 | FLAG/REVIEW |
| Impersonación | Cuenta nueva + perfil falso | 40-70 | REVIEW |
| Comportamiento Anómalo | Mensajes en masa, Cuenta muy nueva | 20-50 | FLAG |

## 📝 Logs y Auditoría

Todos los análisis se guardan en:
- `database/logs/ia_guardian_logs.db`
- `database/logs/whatsapp_messages.db`

Consultar logs:
```bash
# Ver últimos análisis
GET /api/admin/logs/analysis?limit=50

# Ver contactos bloqueados
GET /api/admin/logs/blocked-contacts

# Exportar reporte
GET /api/admin/reports/export?format=csv&date_range=7d
```

## 🤝 Contribuir

1. Fork el proyecto
2. Crear rama feature (`git checkout -b feature/AmazingFeature`)
3. Commit cambios (`git commit -m 'Add AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abrir Pull Request

## 📄 Licencia

MIT - Ver LICENSE.md

## 📧 Contacto

- WhatsApp Business: +51 930 894 004
- Email: soporte@realestateguardian.com
- Issues: https://github.com/jjanesmd-collab/GUIA-INMOBILIARIA-/issues

## 🔒 Seguridad

⚠️ Este proyecto maneja datos sensibles. Asegúrate de:
- Usar HTTPS en producción
- Implementar autenticación JWT
- Cumplir con GDPR y regulaciones locales
- Hacer auditorías de seguridad regularmente
- Encriptar datos en reposo

---

**Última actualización:** 2026-07-24
**Versión:** 1.0.0-beta
**Estado:** 🟡 En Desarrollo
