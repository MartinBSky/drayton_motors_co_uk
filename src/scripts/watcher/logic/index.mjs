import sh from 'shelljs'
import chokidar from 'chokidar'
import matter from 'gray-matter'
import chalk from 'chalk'
import { franchises } from '../config/franchises.mjs'

chokidar.watch('./watcher', {
  // Ignore franchise-specific includes
  // Then use this directory to store any code not shared between franchises
  ignored: '**/inc/**/*',
}).on('change', (path, stats) => {
  console.log("File changed")
  const filePath = path.replace(/\\/g, '/')
  compileTemplate(filePath)
  debouncedMerge();
});

function debounce(func, wait) {
  let timeout;
  return function(...args) {
    const context = this;
    clearTimeout(timeout);
    timeout = setTimeout(() => func.apply(context, args), wait);
  };
}

const debouncedMerge = debounce(() => {
  sh.exec('node src/scripts/watcher/logic/merge.mjs');
}, 5000);


// Get front matter from file
async function compileTemplate(file) {
  const matterFile = matter.read(file);
  const fileName = file.split('watcher/').pop();
  let config = null;
  //
  try {
    config = JSON.parse(sh.cat('src/scripts/watcher/config/config.json').toString());
  } catch (error) {
    console.error(chalk.red('Error parsing config.json, falling back to default data source:'));
    // console.error('Error parsing config.json, falling back to default data source:', error);
  }

  franchises.forEach(franchise => setDataAndRenderFromTemplate(config, franchise, file, matterFile, fileName))

}


function setDataAndRenderFromTemplate(config, franchise, file, matterFile, fileName) {
  const dataToRender = config[franchise][file] ? config[franchise][file] : matterFile.data;
  dataToRender.global = config[franchise]['global'];
  delete dataToRender.global.path
  const populateTemplate = (data, content) => eval('`' + content + '`');
  const populatedTemplate = populateTemplate(dataToRender, matterFile.content).replace(/^\s*[\r\n]/gm, '').trim();

  // Write to file
  if (!sh.test('-d', `./${franchise}`)) sh.mkdir(`./${franchise}`)
  const directories = fileName.split('/').filter(item => !/aspx|ascx/.test(item))
  directories.forEach(dir => {
    if (!sh.test('-d', `./${franchise}/${dir}`)) sh.mkdir(`./${franchise}/${dir}`)
  })
  sh.ShellString(populatedTemplate).to(`./${franchise}/${fileName}`);
  return
}