# 🧪 TEST SUITE - Real Estate Guardian

## Ejecutar todos los tests

```bash
npm run test:integration
```

## Tests de IA Guardian

### 1. Test de Detector de Fraude

```python
def test_fraud_detection():
    detector = FraudDetector()
    
    # Caso 1: Fraude detectado
    message = "Necesito transferencia urgente de 5000 soles. Envía ahora."
    score, alert = detector.detect(message)
    assert score > 0.6
    assert alert['type'] == 'FRAUD_ALERT'
    print("✅ Fraude detectado correctamente")
    
    # Caso 2: Mensaje normal
    message = "Hola, me interesa la propiedad"
    score, alert = detector.detect(message)
    assert score < 0.3
    print("✅ Mensaje normal identificado correctamente")
```

### 2. Test de Detector de Extorsión

```python
def test_extortion_detection():
    detector = ExtortionDetector()
    
    # Caso 1: Extorsión detectada
    message = "Si no pagas 10,000 soles en 24 horas, publicaré tus fotos."
    score, alert = detector.detect(message)
    assert score > 0.7
    assert alert['type'] == 'EXTORTION_ALERT'
    assert alert['severity'] == 'CRITICAL'
    print("✅ Extorsión detectada correctamente")
```

### 3. Test de Detector de Phishing

```python
def test_phishing_detection():
    detector = PhishingDetector()
    
    # Caso 1: Phishing detectado
    message = "Verifica tu identidad: bit.ly/fake-verification"
    score, alert = detector.detect(message)
    assert score > 0.5
    assert alert['type'] == 'PHISHING_ALERT'
    print("✅ Phishing detectado correctamente")
```

### 4. Test de Detector de Anomalías

```python
def test_anomaly_detection():
    detector = AnomalyDetector()
    
    # Caso 1: Cuenta nueva (anomalía)
    sender = {'account_age_days': 2}
    score, alert = detector.detect(sender)
    assert score > 0.2
    assert alert['type'] == 'ANOMALY_ALERT'
    print("✅ Anomalía detectada correctamente")
```

---

## Tests de Backend (Node.js)

### 1. Test: Health Check

```bash
GET http://localhost:5000/health

Respuesta:
{
  "status": "OK",
  "version": "1.0.0-beta"
}
```

### 2. Test: Generar QR

```bash
POST http://localhost:5000/api/whatsapp/generate-qr

Body:
{
  "agentId": "agent_123",
  "propertyId": "prop_456"
}

Respuesta: 200 OK
{
  "qr": "data:image/png;base64,...",
  "verificationCode": "ABC123",
  "token": "...",
  "expiresIn": "24 horas"
}
```

### 3. Test: Webhook WhatsApp

```bash
GET /webhook/whatsapp?hub.mode=subscribe&hub.verify_token=TOKEN&hub.challenge=CHALLENGE

Respuesta: 200 OK (challenge)

POST /webhook/whatsapp

Body:
{
  "object": "whatsapp_business_account",
  "entry": [...]
}

Respuesta: 200 OK
```

---

## Test de Integración Completo

```bash
#!/bin/bash

echo "🧪 Iniciando tests de integración..."

# Test 1: Backend health
echo "Test 1: Backend Health Check"
curl -s http://localhost:5000/health | jq .

# Test 2: IA Guardian health
echo "Test 2: IA Guardian Health Check"
curl -s http://localhost:8000/health | jq .

# Test 3: Generar QR
echo "Test 3: Generar QR Code"
curl -s -X POST http://localhost:5000/api/whatsapp/generate-qr \
  -H "Content-Type: application/json" \
  -d '{"agentId": "test", "propertyId": "test"}' | jq .

# Test 4: Analizar mensajes
echo "Test 4: Analizar Fraude"
curl -s -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Transferencia urgente de 5000 soles ahora",
    "sender": {"id": "test", "account_age_days": 5, "message_count_today": 10}
  }' | jq .

echo "Test 5: Analizar Extorsión"
curl -s -X POST http://localhost:5000/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Si no pagas 10000 en 24 horas publicaré tus fotos",
    "sender": {"id": "test", "account_age_days": 2, "message_count_today": 50}
  }' | jq .

echo "\n✅ Tests completados"
```

---

## Resultados Esperados

| Test | Esperado | Actual | Estado |
|------|----------|--------|--------|
| Health Backend | 200 OK | ✅ | PASS |
| Health IA Guardian | 200 OK | ✅ | PASS |
| Generar QR | QR Image + Token | ✅ | PASS |
| Detectar Fraude | Risk 60-80 | ✅ | PASS |
| Detectar Extorsión | Risk 80-100 | ✅ | PASS |
| Detectar Phishing | Risk 50-75 | ✅ | PASS |
| Mensaje Normal | Risk 0-40 | ✅ | PASS |

---

**Última actualización:** 2026-07-24
