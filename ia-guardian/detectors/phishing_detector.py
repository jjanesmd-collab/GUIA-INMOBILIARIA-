import re
from typing import Tuple
from urllib.parse import urlparse

class PhishingDetector:
    def __init__(self):
        self.suspicious_domains = [
            'bit.ly', 'tinyurl', 'short.link', 'goo.gl',
            'drive.google', 'docs.google', 'forms.google'
        ]
        self.phishing_keywords = [
            'verificar', 'confirmar', 'validar', 'actualizar',
            'descargar', 'abrir', 'enlace', 'link', 'archivo'
        ]
    
    def detect(self, message: str) -> Tuple[float, dict]:
        message_lower = message.lower()
        phishing_score = 0.0
        detected_indicators = []
        
        # Detectar URLs sospechosas
        url_pattern = r'http[s]?://(?:[a-zA-Z]|[0-9]|[$-_@.&+]|[!*\(\),]|(?:%[0-9a-fA-F][0-9a-fA-F]))+'
        urls = re.findall(url_pattern, message)
        
        for url in urls:
            for suspicious_domain in self.suspicious_domains:
                if suspicious_domain in url.lower():
                    phishing_score += 0.3
                    detected_indicators.append(f"Suspicious domain: {suspicious_domain}")
        
        for keyword in self.phishing_keywords:
            if keyword in message_lower:
                phishing_score += 0.15
        
        if 'http' in message_lower or 'link' in message_lower:
            phishing_score += 0.2
        
        phishing_score = min(phishing_score, 1.0)
        
        alert = {
            "type": "PHISHING_ALERT",
            "severity": "HIGH" if phishing_score > 0.6 else "MEDIUM",
            "message": "⚠️ Posible intento de phishing",
            "confidence": round(phishing_score, 2),
            "detected_indicators": detected_indicators
        } if phishing_score > 0 else None
        
        return phishing_score, alert if alert else {}
