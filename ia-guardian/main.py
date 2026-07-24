from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import logging
import os
from dotenv import load_dotenv
from .detectors.fraud_detector import FraudDetector
from .detectors.extortion_detector import ExtortionDetector
from .detectors.phishing_detector import PhishingDetector
from .detectors.anomaly_detector import AnomalyDetector

load_dotenv()

app = FastAPI(
    title="IA Guardian",
    description="AI-powered fraud and extortion detection system",
    version="1.0.0-beta"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

logger = logging.getLogger(__name__)

class MessageAnalysisRequest(BaseModel):
    message: str
    sender: dict = {}

class AnalysisResponse(BaseModel):
    risk_score: int
    risk_level: str
    alerts: list
    action: dict

fraud_detector = FraudDetector()
extortion_detector = ExtortionDetector()
phishing_detector = PhishingDetector()
anomaly_detector = AnomalyDetector()

@app.get("/health")
async def health():
    return {"status": "OK", "version": "1.0.0-beta"}

@app.post("/analyze-message", response_model=AnalysisResponse)
async def analyze_message(request: MessageAnalysisRequest):
    try:
        message = request.message
        sender = request.sender
        
        risk_score = 0
        alerts = []
        
        fraud_score, fraud_alert = fraud_detector.detect(message)
        if fraud_score > float(os.getenv('AI_FRAUD_THRESHOLD', 0.65)):
            risk_score += 40
            alerts.append(fraud_alert)
        
        extortion_score, extortion_alert = extortion_detector.detect(message)
        if extortion_score > float(os.getenv('AI_EXTORTION_THRESHOLD', 0.70)):
            risk_score += 50
            alerts.append(extortion_alert)
        
        phishing_score, phishing_alert = phishing_detector.detect(message)
        if phishing_score > float(os.getenv('AI_PHISHING_THRESHOLD', 0.60)):
            risk_score += 35
            alerts.append(phishing_alert)
        
        anomaly_score, anomaly_alert = anomaly_detector.detect(sender)
        if anomaly_score > float(os.getenv('AI_ANOMALY_THRESHOLD', 0.60)):
            risk_score += 25
            alerts.append(anomaly_alert)
        
        risk_score = min(risk_score, 100)
        
        if risk_score >= 80:
            risk_level = "CRITICAL"
            action_type = "BLOCK"
        elif risk_score >= 60:
            risk_level = "HIGH"
            action_type = "REVIEW"
        elif risk_score >= 40:
            risk_level = "MEDIUM"
            action_type = "FLAG"
        else:
            risk_level = "LOW"
            action_type = "ALLOW"
        
        return AnalysisResponse(
            risk_score=risk_score,
            risk_level=risk_level,
            alerts=alerts,
            action={
                "type": action_type,
                "description": get_action_description(action_type)
            }
        )
    except Exception as e:
        logger.error(f"Error analyzing message: {e}")
        raise HTTPException(status_code=500, detail=str(e))

def get_action_description(action_type: str) -> str:
    descriptions = {
        "BLOCK": "Mensaje bloqueado automáticamente",
        "REVIEW": "Requiere revisión humana",
        "FLAG": "Mensaje marcado como sospechoso",
        "ALLOW": "Mensaje permitido"
    }
    return descriptions.get(action_type, "")

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
