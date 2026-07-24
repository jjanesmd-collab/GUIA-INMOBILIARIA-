const express = require('express');
const router = express.Router();
const qrcode = require('qrcode');
const crypto = require('crypto');

router.post('/generate-qr', async (req, res) => {
  try {
    const { agentId, propertyId } = req.body;
    const token = crypto.randomBytes(32).toString('hex');
    const verificationCode = Math.random().toString(36).substring(2, 8).toUpperCase();
    const waLink = `https://wa.me/${process.env.WHATSAPP_PHONE_NUMBER}?text=Codigo:${verificationCode}`;
    const qrImage = await qrcode.toDataURL(waLink);
    
    res.json({
      qr: qrImage,
      verificationCode,
      token,
      expiresIn: '24 horas'
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;
