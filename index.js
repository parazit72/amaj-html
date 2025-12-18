// Simple Express.js application example
// نمونه برنامه ساده Express.js

const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => {
  res.send(`
    <!DOCTYPE html>
    <html>
    <head>
      <title>Docker Example App</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          max-width: 800px;
          margin: 50px auto;
          padding: 20px;
          text-align: center;
        }
        h1 { color: #2496ed; }
        .info { background: #f0f0f0; padding: 20px; border-radius: 8px; margin: 20px 0; }
      </style>
    </head>
    <body>
      <h1>🐳 Docker Application Running!</h1>
      <h2>برنامه داکر در حال اجرا است! 🐳</h2>
      <div class="info">
        <p><strong>Container Name:</strong> ${process.env.HOSTNAME || 'N/A'}</p>
        <p><strong>Environment:</strong> ${process.env.NODE_ENV || 'development'}</p>
        <p><strong>Port:</strong> ${PORT}</p>
      </div>
      <p>This is a sample Node.js application running in Docker.</p>
      <p>این یک نمونه برنامه Node.js است که در داکر اجرا می‌شود.</p>
    </body>
    </html>
  `);
});

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'healthy', timestamp: new Date().toISOString() });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server is running on port ${PORT}`);
  console.log(`سرور در حال اجرا روی پورت ${PORT} است`);
});
