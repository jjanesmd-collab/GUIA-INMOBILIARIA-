# 📱 Guía de Integración WhatsApp Business

## 1. Obtener Credenciales

### Step 1: Crear Meta Business Account
1. Ir a https://business.facebook.com/
2. Crear cuenta de negocios
3. Verificar negocio

### Step 2: Obtener WhatsApp Business API
1. Ir a https://developers.facebook.com/
2. Crear aplicación
3. Seleccionar tipo: "Negocios"
4. Agregar producto "WhatsApp Business API"

### Step 3: Obtener Credenciales
- **Phone Number ID:** 930894004
- **Business Account ID:** (disponible en configuración)
- **Access Token:** (generar en Settings > API Tokens)
- **Verify Token:** (crear uno custom)

---

## 2. Configurar QR Code Dinámico

### ¿Por qué QR dinámico?
- No se puede falsificar
- Expira después de 24 horas
- Token único por escaneo
- Verificación de código adicional

### Cómo Funciona:

```
1. Agente/Propiedad
        ↓
2. Generar QR Code (Backend)
   ├─ Token único (32 bytes hexadecimal)
   ├─ Código de verificación (6 caracteres)
   ├─ Expiración (24 horas)
   └─ WhatsApp link
        ↓
3. Usuario escanea QR
        ↓
4. Abre WhatsApp con mensaje pre-cargado
        ↓
5. Verifica código + token
        ↓
6. Identidad confirmada
```

---

## 3. Configurar Webhook

### En Meta App:

1. Ir a Configuración > Webhooks
2. Editar Webhook:
   - **URL:** `https://tu-dominio.com/webhook/whatsapp`
   - **Verify Token:** (el que configuraste en .env)
3. Suscribirse a eventos:
   - ✅ messages
   - ✅ message_status
   - ✅ message_template_status_update

### Validación en Backend:

```javascript
// GET /webhook/whatsapp?hub.mode=subscribe&hub.verify_token=TOKEN&hub.challenge=CHALLENGE
if (token === process.env.WHATSAPP_VERIFY_TOKEN) {
  res.send(challenge);
}
```

---

## 4. Pruebas

### Test 1: Enviar Mensaje de Prueba

```bash
curl -X POST https://graph.instagram.com/v18.0/PHONE_NUMBER_ID/messages \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "messaging_product": "whatsapp",
    "to": "+51930894004",
    "type": "text",
    "text": {
      "body": "¡Hola! Tu propiedad está lista. Abre: wa.me/..."
    }
  }'
```

### Test 2: Verificar Webhook

```bash
curl -X GET "http://localhost:5000/webhook/whatsapp?hub.mode=subscribe&hub.verify_token=your_token&hub.challenge=challenge123"
```

---

## 5. Seguridad

### ✅ Implementado:
- [x] QR dinámico con expiración
- [x] Token único por escaneo
- [x] Verificación de código
- [x] Webhook verification
- [x] Rate limiting
- [x] HTTPS en producción

### ⚠️ Por Implementar:
- [ ] Encriptación end-to-end
- [ ] 2FA para agentes
- [ ] Auditoría de logs

---

## 6. Troubleshooting

### Error: "Invalid verify token"
- Asegúrate que WHATSAPP_VERIFY_TOKEN coincida en Meta App y .env

### Error: "Webhook not responding"
- Verifica que backend esté en puerto 5000
- Comprueba URL pública/HTTPS
- Revisa firewall

### Error: "Message not sent"
- Verifica que el número tenga formato internacional (+51...)
- Comprueba que tengas suficientes mensajes disponibles
- Revisa el Access Token es válido

---

**Última actualización:** 2026-07-24
