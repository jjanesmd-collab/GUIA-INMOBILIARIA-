import React, { useState, useEffect } from 'react';
import axios from 'axios';
import './Guardian.css';

const Guardian = () => {
  const [alerts, setAlerts] = useState([]);
  const [stats, setStats] = useState({});
  const [testMessage, setTestMessage] = useState('');
  const [analysisResult, setAnalysisResult] = useState(null);

  useEffect(() => {
    fetchStats();
  }, []);

  const fetchStats = async () => {
    try {
      // Placeholder para stats
      setStats({
        total_analyzed: 1250,
        frauds_detected: 45,
        extortions_blocked: 12,
        block_rate: 4.5
      });
    } catch (error) {
      console.error('Error fetching stats:', error);
    }
  };

  const testAnalysis = async () => {
    if (!testMessage.trim()) return;

    try {
      const response = await axios.post('http://localhost:5000/api/ai/analyze-message', {
        message: testMessage,
        sender: { id: 'test_user', account_age_days: 5, message_count_today: 10 }
      });
      setAnalysisResult(response.data);
    } catch (error) {
      console.error('Error analyzing message:', error);
      alert('Error al analizar el mensaje');
    }
  };

  const getRiskColor = (level) => {
    const colors = {
      CRITICAL: '#dc3545',
      HIGH: '#fd7e14',
      MEDIUM: '#ffc107',
      LOW: '#28a745',
      SAFE: '#17a2b8'
    };
    return colors[level] || '#6c757d';
  };

  return (
    <div className="guardian-dashboard">
      <h1>🛡️ IA Guardian - Centro de Control</h1>

      <div className="stats-grid">
        <div className="stat-card">
          <h3>Mensajes Analizados</h3>
          <p className="stat-value">{stats.total_analyzed}</p>
        </div>
        <div className="stat-card fraud">
          <h3>Fraudes Detectados</h3>
          <p className="stat-value">{stats.frauds_detected}</p>
        </div>
        <div className="stat-card danger">
          <h3>Extorsiones Bloqueadas</h3>
          <p className="stat-value">{stats.extortions_blocked}</p>
        </div>
        <div className="stat-card success">
          <h3>Tasa de Bloqueo</h3>
          <p className="stat-value">{stats.block_rate}%</p>
        </div>
      </div>

      <div className="test-section">
        <h2>🧪 Prueba IA Guardian</h2>
        <textarea
          value={testMessage}
          onChange={(e) => setTestMessage(e.target.value)}
          placeholder="Ingresa un mensaje para analizar..."
          rows="4"
        />
        <button onClick={testAnalysis}>Analizar Mensaje</button>

        {analysisResult && (
          <div className="analysis-result">
            <h3>Resultado del Análisis</h3>
            <div className="result-card" style={{ borderLeft: `4px solid ${getRiskColor(analysisResult.risk_level)}` }}>
              <p><strong>Nivel de Riesgo:</strong> <span style={{ color: getRiskColor(analysisResult.risk_level) }}>{analysisResult.risk_level}</span></p>
              <p><strong>Score:</strong> {analysisResult.risk_score}/100</p>
              <p><strong>Acción:</strong> {analysisResult.action.type}</p>
              <p><strong>Descripción:</strong> {analysisResult.action.description}</p>
              {analysisResult.alerts.length > 0 && (
                <div className="alerts-list">
                  <strong>Alertas:</strong>
                  {analysisResult.alerts.map((alert, idx) => (
                    <div key={idx} className={`alert alert-${alert.type}`}>
                      <p>{alert.message}</p>
                      <small>Confianza: {(alert.confidence * 100).toFixed(0)}%</small>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>
        )}
      </div>

      <div className="alerts-section">
        <h2>⚠️ Alertas Activas</h2>
        {alerts.length === 0 ? (
          <p className="no-alerts">✅ No hay alertas activas</p>
        ) : (
          alerts.map((alert, idx) => (
            <div key={idx} className="alert-item">
              {alert.message}
            </div>
          ))
        )}
      </div>
    </div>
  );
};

export default Guardian;
