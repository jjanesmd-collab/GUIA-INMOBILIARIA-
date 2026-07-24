const express = require('express');
const router = express.Router();
const axios = require('axios');

router.post('/analyze-message', async (req, res) => {
  try {
    const { message, sender } = req.body;
    const response = await axios.post(
      `${process.env.IA_GUARDIAN_API_URL}/analyze-message`,
      { message, sender },
      { timeout: 10000 }
    );
    res.json(response.data);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;
