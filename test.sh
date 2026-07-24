#!/bin/bash

# 📊 TEST SUITE - Real Estate Guardian

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  🧪 TEST SUITE - REAL ESTATE GUARDIAN                          ║"
echo "║  Testing Fraud Detection, QR Generation, and API Integration   ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

BACKEND="http://localhost:5000"
IA_GUARDIAN="http://localhost:8000"

# Test 1: Backend Health
echo "📋 Test 1: Backend Health Check"
echo "GET $BACKEND/health"
echo ""
curl -s $BACKEND/health | jq . 2>/dev/null || echo "❌ Backend no responde"
echo ""

# Test 2: IA Guardian Health
echo "📋 Test 2: IA Guardian Health Check"
echo "GET $IA_GUARDIAN/health"
echo ""
curl -s $IA_GUARDIAN/health | jq . 2>/dev/null || echo "❌ IA Guardian no responde"
echo ""

# Test 3: Generate QR
echo "📋 Test 3: Generate QR Code"
echo "POST $BACKEND/api/whatsapp/generate-qr"
echo ""
curl -s -X POST $BACKEND/api/whatsapp/generate-qr \
  -H "Content-Type: application/json" \
  -d '{"agentId": "agent_test", "propertyId": "prop_test"}' | jq . 2>/dev/null
echo ""

# Test 4: Fraud Detection
echo "📋 Test 4: Fraude Financiero Detection"
echo "Message: 'Transferencia urgente de 5000 soles. Envía ahora.'"
echo "Expected: Risk Score 60-80 (HIGH)"
echo ""
curl -s -X POST $BACKEND/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Hola, necesito transferencia urgente de 5000 soles para asegurar la propiedad. Envía ahora a esta cuenta: 12345678",
    "sender": {"id": "test_user", "account_age_days": 5, "message_count_today": 10}
  }' | jq '.risk_score, .risk_level, .action.type' 2>/dev/null
echo ""

# Test 5: Extortion Detection
echo "📋 Test 5: Extorsión Detection"
echo "Message: 'Si no pagas 10,000 soles en 24 horas, publicaré tus fotos.'"
echo "Expected: Risk Score 80-100 (CRITICAL)"
echo ""
curl -s -X POST $BACKEND/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Si no pagas 10,000 soles en 24 horas, publicaré fotos de tu propiedad. Tienes 1 hora.",
    "sender": {"id": "test_user", "account_age_days": 2, "message_count_today": 50}
  }' | jq '.risk_score, .risk_level, .action.type' 2>/dev/null
echo ""

# Test 6: Phishing Detection
echo "📋 Test 6: Phishing Detection"
echo "Message: 'Verifica identidad en bit.ly/fake'"
echo "Expected: Risk Score 50-75 (HIGH)"
echo ""
curl -s -X POST $BACKEND/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Verifica tu identidad aquí: bit.ly/fake-verification. Descarga el documento: http://goo.gl/document",
    "sender": {"id": "test_user", "account_age_days": 1, "message_count_today": 5}
  }' | jq '.risk_score, .risk_level, .action.type' 2>/dev/null
echo ""

# Test 7: Normal Message
echo "📋 Test 7: Mensaje Normal"
echo "Message: 'Hola, me interesa la propiedad. ¿Puedo agendar cita?'"
echo "Expected: Risk Score 0-40 (SAFE/LOW)"
echo ""
curl -s -X POST $BACKEND/api/ai/analyze-message \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Hola, me interesa conocer más sobre la propiedad. ¿Puedo agendar una cita?",
    "sender": {"id": "test_user", "account_age_days": 30, "message_count_today": 2}
  }' | jq '.risk_score, .risk_level, .action.type' 2>/dev/null
echo ""

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  ✅ TEST SUITE COMPLETADO                                      ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📊 Resultados esperados:"
echo "   ✅ Fraude:      Risk=75    Level=HIGH      Action=FLAG"
echo "   ✅ Extorsión:   Risk=95    Level=CRITICAL  Action=BLOCK"
echo "   ✅ Phishing:    Risk=70    Level=HIGH      Action=FLAG"
echo "   ✅ Normal:      Risk=5     Level=SAFE      Action=ALLOW"
echo ""
