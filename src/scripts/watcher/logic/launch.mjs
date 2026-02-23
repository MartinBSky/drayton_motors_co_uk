import express from 'express'
import sh from 'shelljs'
import dayjs from 'dayjs'
import open from 'open';

const app = express()
const port = 65535

app.get('/', (req, res) => {
  const indexFile = sh.cat('src/scripts/watcher/data-view/index.html').toString();
  // const config = `<script>${sh.cat('src/scripts/watcher/data-view/js/index.js').toString()}</script>`;
  res.setHeader("Content-Type", "text/html");
  res.writeHead(200);
  res.end(indexFile);
})

app.use(express.json());

app.get('/config', (req, res) => {
  console.log('config triggered');
  res.setHeader("Content-Type", "application/json");
  const config = JSON.parse(sh.cat('src/scripts/watcher/config/config.json').toString());
  // // res.writeHead(200);
  // const { answer } = req.body;
  // const d = { answer: answer }
  // const now = dayjs().format('DD-MM-YYYY-hh_mm').replace(/\s/g, '-');
  // sh.ShellString(JSON.stringify(d)).to(`src/scripts/watcher/data-view/dl/config-${now}.json`);
  res.json(config);
});

app.post('/submit', (req, res) => {
  res.setHeader("Content-Type", "application/json");
  // res.writeHead(200);
  // const { answer } = req.body;
  // console.log('body is :', req.body);
  // console.log('type of body is :', typeof req.body);
  // const d = { answer: answer }
  const now = dayjs().format('DD-MM-YYYY-hh_mm').replace(/\s/g, '-');
  sh.ShellString(JSON.stringify(req.body)).to(`src/scripts/watcher/data-view/dl/config-${now}.json`);
  res.json({ message: `Form successfully submitted!, ${JSON.stringify(req.body)}` });
});

app.listen(port, () => {
  console.log(`Example app listening on port ${port}`);

  (async () => {
    await open(`http://localhost:${port}`);
  })();
})