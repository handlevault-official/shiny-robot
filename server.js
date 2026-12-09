import express from 'express';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const app = express();
const PORT = Number(process.env.PORT) || 3000;
const HOST = '0.0.0.0';
const INDEX_FILE = path.join(__dirname, 'index.html');
const ASSETS_DIR = path.join(__dirname, 'assets');

app.disable('x-powered-by');

app.use('/assets', express.static(ASSETS_DIR, { fallthrough: false }));

app.get(['/', '/index.html'], (_req, res) => {
  res.sendFile(INDEX_FILE);
});

app.use((req, res, next) => {
  if (req.method !== 'GET' && req.method !== 'HEAD') {
    return next();
  }
  res.sendFile(INDEX_FILE);
});

app.use((err, _req, res, next) => {
  if (err && err.status === 404) {
    return res.status(404).send('Not found');
  }
  return next(err);
});

app.listen(PORT, HOST, () => {
  console.log(`Static server listening at http://${HOST}:${PORT}`);
});
