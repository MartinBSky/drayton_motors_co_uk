import express from 'express'
import sh from 'shelljs'
import dayjs from 'dayjs'
import open from 'open';

const app = express()
const port = 65535
app.use(express.static('src/scripts/watcher/data-view/public'));
app.use(express.json());

app.get('/config', (req, res) => {
  res.setHeader("Content-Type", "application/json");
  const config = JSON.parse(sh.cat('src/scripts/watcher/config/config.json').toString());
  res.json(config);
});

app.post('/submit', (req, res) => {
  res.setHeader("Content-Type", "application/json");
  // res.writeHead(200);
  // const now = dayjs().format('DD-MM-YYYY-hh_mm').replace(/\s/g, '-');
  sh.ShellString(JSON.stringify(req.body)).to(`src/scripts/watcher/config/config.json`);
  res.json({ message: `Form successfully submitted!` });
});

app.listen(port, () => {
  console.log(`Example app listening on port ${port}`);

  (async () => {
    await open(`http://localhost:${port}`);
  })();
})