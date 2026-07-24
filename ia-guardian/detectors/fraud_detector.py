import re
from typing import Tuple

class FraudDetector:
    def __init__(self):
        self.fraud_keywords = [
            'transferencia', 'depósito', 'tarjeta', 'pago',
            'bitcoin', 'cryptocurrency', 'criptomoneda',
            'pago por adelantado', 'anticipo', 'urgente',
            'inmediato', 'ahora', 'rápido', 'cuenta bancaria'
        ]
        self.urgent_keywords = ['urgente', 'rápido', 'ahora', 'inmediato', '24 horas']
    
    def detect(self, message: str) -> Tuple[float, dict]:
        message_lower = message.lower()
        fraud_score = 0.0
        detected_keywords = []
        
        for keyword in self.fraud_keywords:
            if keyword in message_lower:
                fraud_score += 0.15
                detected_keywords.append(keyword)
        
        urgent_count = sum(1 for word in self.urgent_keywords if word in message_lower)
        if urgent_count > 0:
            fraud_score += urgent_count * 0.1
        
        if any(keyword in message_lower for keyword in ['cuánto cuesta', 'precio', 'pago']):
            if any(word in message_lower for word in self.urgent_keywords):
                fraud_score += 0.2
        
        fraud_score = min(fraud_score, 1.0)
        
        alert = {
            "type": "FRAUD_ALERT",
            "severity": "HIGH" if fraud_score > 0.7 else "MEDIUM",
            "message": "⚠️ Posible intento de fraude financiero",
            "confidence": round(fraud_score, 2),
            "detected_keywords": detected_keywords
        } if fraud_score > 0 else None
        
        return fraud_score, alert if alert else {}
