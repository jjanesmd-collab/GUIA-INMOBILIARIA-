const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const dotenv = require('dotenv');
const logger = require('./utils/logger');

dotenv.config();

const app = express();

app.use(helmet());
app.use(cors());
app.use(express.json());

app.get('/health', (req, res) => {
  res.json({ status: 'OK', version: '1.0.0-beta' });
});

app.use('/api/whatsapp', require('./routes/whatsapp'));
app.use('/api/ai', require('./routes/ai'));
app.use('/webhook', require('./routes/webhooks'));

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  logger.info(`Backend running on port ${PORT}`);
});

module.exports = app;
