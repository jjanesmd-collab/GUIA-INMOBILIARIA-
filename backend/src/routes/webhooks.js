const express = require('express');
const router = express.Router();
const axios = require('axios');
const logger = require('../utils/logger');

router.get('/whatsapp', (req, res) => {
  const token = req.query['hub.verify_token'];
  const challenge = req.query['hub.challenge'];
  if (token === process.env.WHATSAPP_VERIFY_TOKEN) {
    res.send(challenge);
  } else {
    res.sendStatus(403);
  }
});

router.post('/whatsapp', async (req, res) => {
  try {
    const { entry } = req.body;
    if (!entry) return res.sendStatus(200);
    
    for (const item of entry) {
      const message = item.changes?.[0]?.value?.messages?.[0];
      if (!message) continue;
      
      const sender = message.from;
      const text = message.text?.body || '';
      
      logger.info(`Mensaje de ${sender}: ${text.substring(0, 50)}`);
      
      await axios.post(
        `${process.env.IA_GUARDIAN_API_URL}/analyze-message`,
        { message: text, sender: { id: sender } },
        { timeout: 10000 }
      ).catch(err => logger.error('IA Guardian error:', err));
    }
    res.sendStatus(200);
  } catch (error) {
    logger.error('Webhook error:', error);
    res.sendStatus(500);
  }
});

module.exports = router;
