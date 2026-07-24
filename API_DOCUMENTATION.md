# 📚 Documentación de APIs

## Base URLs

- **Backend:** `http://localhost:5000`
- **IA Guardian:** `http://localhost:8000`
- **Frontend:** `http://localhost:3000`

---

## Endpoints del Backend

### 1. Health Check

```http
GET /health
```

**Respuesta:**
```json
{
  "status": "OK",
  "version": "1.0.0-beta"
}
```

---

### 2. Generar QR Code

```http
POST /api/whatsapp/generate-qr
Content-Type: application/json
```

**Body:**
```json
{
  "agentId": "agent_123",
  "propertyId": "prop_456"
}
```

**Respuesta (200 OK):**
```json
{
  "qr": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMgAAADI...",
  "verificationCode": "ABC123",
  "token": "a1b2c3d4e5f6...",
  "expiresIn": "24 horas",
  "waLink": "https://wa.me/+51930894004?text=Codigo:ABC123"
}
```

---

### 3. Verificar QR Code

```http
POST /api/whatsapp/verify-qr
Content-Type: application/json
```

**Body:**
```json
{
  "token": "a1b2c3d4e5f6...",
  "verificationCode": "ABC123"
}
```

**Respuesta (200 OK):**
```json
{
  "success": true,
  "message": "Identidad verificada"
}
```

---

### 4. Analizar Mensaje

```http
POST /api/ai/analyze-message
Content-Type: application/json
```

**Body:**
```json
{
  "message": "Texto del mensaje a analizar",
  "sender": {
    "id": "+51930894004",
    "account_age_days": 5,
    "message_count_today": 10,
    "is_new_contact": false
  }
}
```

**Respuesta (200 OK):**
```json
{
  "risk_score": 75,
  "risk_level": "HIGH",
  "alerts": [
    {
      "type": "FRAUD_ALERT",
      "severity": "HIGH",
      "message": "⚠️ Posible intento de fraude financiero",
      "confidence": 0.75,
      "detected_keywords": ["transferencia", "urgente"]
    }
  ],
  "action": {
    "type": "FLAG",
    "description": "Mensaje marcado como sospechoso"
  }
}
```

---

## Endpoints de IA Guardian

### 1. Health Check

```http
GET /health
```

**Respuesta:**
```json
{
  "status": "OK",
  "version": "1.0.0-beta"
}
```

---

### 2. Analizar Mensaje (Directo)

```http
POST /analyze-message
Content-Type: application/json
```

**Body:**
```json
{
  "message": "Si no pagas 10,000 soles en 24 horas, publicaré tus fotos.",
  "sender": {
    "id": "+51930894004",
    "account_age_days": 2,
    "message_count_today": 50
  }
}
```

**Respuesta (200 OK):**
```json
{
  "risk_score": 95,
  "risk_level": "CRITICAL",
  "alerts": [
    {
      "type": "EXTORTION_ALERT",
      "severity": "CRITICAL",
      "message": "🚨 ALERTA: Posible intento de extorsión",
      "confidence": 0.95,
      "detected_patterns": ["si no .{0,30}(pagas|depositas|envías)"]
    },
    {
      "type": "ANOMALY_ALERT",
      "severity": "MEDIUM",
      "message": "⚠️ Comportamiento inusual detectado",
      "confidence": 0.55,
      "detected_anomalies": ["Cuenta muy nueva: 2 días", "Demasiados mensajes hoy: 50"]
    }
  ],
  "action": {
    "type": "BLOCK",
    "description": "Mensaje bloqueado automáticamente"
  }
}
```

---

## Webhook WhatsApp

### Verificación de Webhook

```http
GET /webhook/whatsapp?hub.mode=subscribe&hub.verify_token=YOUR_TOKEN&hub.challenge=CHALLENGE
```

**Respuesta (200 OK):**
```
CHALLENGE_VALUE
```

### Recibir Mensajes

```http
POST /webhook/whatsapp
Content-Type: application/json
```

**Body (Ejemplo):**
```json
{
  "object": "whatsapp_business_account",
  "entry": [
    {
      "id": "...",
      "changes": [
        {
          "value": {
            "messaging_product": "whatsapp",
            "messages": [
              {
                "from": "+51930894004",
                "id": "wamid.xxx",
                "timestamp": "1234567890",
                "text": {
                  "body": "Hola, me interesa la propiedad"
                },
                "type": "text"
              }
            ]
          },
          "field": "messages"
        }
      ]
    }
  ]
}
```

**Respuesta (200 OK):**
```json
{"success": true}
```

---

## Códigos de Error

| Código | Mensaje | Solución |
|--------|---------|----------|
| 400 | Bad Request | Verifica que el JSON sea válido |
| 401 | Unauthorized | Agrega token de autenticación |
| 404 | Not Found | El endpoint no existe |
| 500 | Server Error | Revisa los logs del servidor |

---

## Matriz de Risk Levels

| Level | Score | Acción | Color |
|-------|-------|--------|-------|
| SAFE | 0-20 | ALLOW | Verde |
| LOW | 20-40 | ALLOW | Azul |
| MEDIUM | 40-60 | FLAG | Amarillo |
| HIGH | 60-80 | REVIEW | Naranja |
| CRITICAL | 80-100 | BLOCK | Rojo |

---

**Última actualización:** 2026-07-24
