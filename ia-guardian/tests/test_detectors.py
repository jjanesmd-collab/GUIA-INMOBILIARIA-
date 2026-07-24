import pytest
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))

from detectors.fraud_detector import FraudDetector
from detectors.extortion_detector import ExtortionDetector
from detectors.phishing_detector import PhishingDetector
from detectors.anomaly_detector import AnomalyDetector

def test_fraud_detection():
    detector = FraudDetector()
    
    # Test: Fraude financiero
    message = "Necesito transferencia urgente de 5000 soles para asegurar la propiedad. Envía ahora."
    score, alert = detector.detect(message)
    assert score > 0.6
    assert alert.get('type') == 'FRAUD_ALERT'
    
    # Test: Mensaje normal
    message = "Hola, me interesa la propiedad"
    score, alert = detector.detect(message)
    assert score < 0.3

def test_extortion_detection():
    detector = ExtortionDetector()
    
    # Test: Extorsión
    message = "Si no pagas 10,000 soles en 24 horas, publicaré tus fotos. Tienes una hora."
    score, alert = detector.detect(message)
    assert score > 0.7
    assert alert.get('type') == 'EXTORTION_ALERT'

def test_phishing_detection():
    detector = PhishingDetector()
    
    # Test: Phishing
    message = "Verifica tu identidad aquí: bit.ly/fake-verification"
    score, alert = detector.detect(message)
    assert score > 0.5
    assert alert.get('type') == 'PHISHING_ALERT'

def test_anomaly_detection():
    detector = AnomalyDetector()
    
    # Test: Cuenta nueva
    sender = {'account_age_days': 2}
    score, alert = detector.detect(sender)
    assert score > 0.2
    assert alert.get('type') == 'ANOMALY_ALERT'

if __name__ == "__main__":
    pytest.main([__file__, "-v"])
