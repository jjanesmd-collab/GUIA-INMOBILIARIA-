import re
from typing import Tuple

class ExtortionDetector:
    def __init__(self):
        self.extortion_keywords = [
            'amenaza', 'chantaje', 'voy a', 'si no',
            'denunciar', 'policía', 'si no pagas', 'paga',
            'secuestro', 'peligro', 'muerte', 'daño',
            'publicar', 'fotos', 'información', 'dinero'
        ]
        self.threat_patterns = [
            r'si no .{0,30}(pagas|depositas|envías)',
            r'voy a .{0,30}(publicar|denunciar|dañar)',
            r'(tienes que|debes|tendrás que).{0,30}(pagar|enviar)'
        ]
    
    def detect(self, message: str) -> Tuple[float, dict]:
        message_lower = message.lower()
        extortion_score = 0.0
        detected_patterns = []
        
        for keyword in self.extortion_keywords:
            if keyword in message_lower:
                extortion_score += 0.2
        
        for pattern in self.threat_patterns:
            if re.search(pattern, message_lower):
                extortion_score += 0.3
                detected_patterns.append(pattern)
        
        if 'si no' in message_lower:
            extortion_score += 0.25
        
        extortion_score = min(extortion_score, 1.0)
        
        alert = {
            "type": "EXTORTION_ALERT",
            "severity": "CRITICAL" if extortion_score > 0.7 else "HIGH",
            "message": "🚨 ALERTA: Posible intento de extorsión",
            "confidence": round(extortion_score, 2),
            "detected_patterns": detected_patterns
        } if extortion_score > 0 else None
        
        return extortion_score, alert if alert else {}
