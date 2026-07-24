import React from 'react';

const Dashboard = () => {
  return (
    <div className="dashboard">
      <h1>🏠 Real Estate Guardian</h1>
      <p>Bienvenido a la plataforma de bienes raíces con protección anti-fraude</p>
      <nav>
        <a href="/dashboard/guardian">🛡️ IA Guardian</a>
        <a href="/properties">🏘️ Propiedades</a>
      </nav>
    </div>
  );
};

export default Dashboard;
