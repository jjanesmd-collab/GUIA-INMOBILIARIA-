from typing import Tuple
from datetime import datetime

class AnomalyDetector:
    def __init__(self):
        self.thresholds = {
            'account_age_days': 7,
            'message_count_today': 50,
            'message_length': 1000
        }
    
    def detect(self, sender: dict) -> Tuple[float, dict]:
        anomaly_score = 0.0
        detected_anomalies = []
        
        account_age = sender.get('account_age_days', 0)
        if account_age < self.thresholds['account_age_days']:
            anomaly_score += 0.25
            detected_anomalies.append(f"Cuenta muy nueva: {account_age} días")
        
        message_count = sender.get('message_count_today', 0)
        if message_count > self.thresholds['message_count_today']:
            anomaly_score += 0.3
            detected_anomalies.append(f"Demasiados mensajes hoy: {message_count}")
        
        if sender.get('is_new_contact', False):
            anomaly_score += 0.2
            detected_anomalies.append("Contacto nuevo")
        
        anomaly_score = min(anomaly_score, 1.0)
        
        alert = {
            "type": "ANOMALY_ALERT",
            "severity": "MEDIUM" if anomaly_score > 0.5 else "LOW",
            "message": "⚠️ Comportamiento inusual detectado",
            "confidence": round(anomaly_score, 2),
            "detected_anomalies": detected_anomalies
        } if anomaly_score > 0 else None
        
        return anomaly_score, alert if alert else {}
