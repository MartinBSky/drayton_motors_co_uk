import sh from 'shelljs'
import chokidar from 'chokidar'
import matter from 'gray-matter'
import chalk from 'chalk'
import { franchises } from '../config/franchises.mjs'
import {utils} from '../util-functions/index.mjs'

const franchisesArrIsExists = franchises != null && franchises.length > 0
if (!franchisesArrIsExists) franchisesNotSetErrorMessage()
const config = checkIfConfigExists()

chokidar.watch('./watcher', {
  // Ignore franchise-specific includes
  // Then use this directory to store any code not shared between franchises
  ignored: '**/inc/watcher-ignore/**/*',
}).on('change', (path, stats) => {
  console.log("File changed")
  const filePath = path.replace(/\\/g, '/')
  compileTemplate(filePath, config)
  // If there is a config file, merge any changes made
  // to the front matter into the config (for each franchise)
  if (config) debouncedMerge();
});

function checkIfConfigExists() {
  const configPath = 'src/scripts/watcher/config/config.json'
  let config = (sh.test('-f', configPath)) ? JSON.parse(sh.cat(configPath).toString()) : null
  if (!config) {
    noConfigWarningMessage()
  }
  return config
}


// Get front matter from file
async function compileTemplate(file, config) {
  const matterFile = matter.read(file);
  const fileName = file.split('watcher/').pop();
  if (fileName === 'shared.aspx') return
  const franchisesToActOn = (config) ? franchises : franchises.slice(0, 1);
  franchisesToActOn.forEach(franchise => setDataAndRenderFromTemplate(config, franchise, file, matterFile, fileName))
}


function setDataAndRenderFromTemplate(config, franchise, file, matterFile, fileName) {
  const configFileExists = config != null
  const fileData = (configFileExists) ? config[franchise][file] : matterFile.data;
  const globalData = (configFileExists) ? config[franchise]['global'] : matter.read('./watcher/shared.aspx').data;
  delete globalData.path
  // const utils = {cmsVehicle}
  // let dataToRender = Object.create(utils)
  const dataToRender = Object.create(utils);
  Object.assign(dataToRender, fileData, globalData)
  const populateTemplate = (data, content) => eval('`' + content + '`');
  const populatedTemplate = populateTemplate(dataToRender, matterFile.content).replace(/^\s*[\r\n]/gm, '').trim();

  // Write to file
  if (!sh.test('-d', `./${franchise}`)) sh.mkdir(`./${franchise}`)
  const directories = fileName.split('/').filter(item => !/aspx|ascx/.test(item)).join('/')
  if (!sh.test('-d', `./${franchise}/${directories}`)) sh.mkdir('-p', `./${franchise}/${directories}`)
  sh.ShellString(populatedTemplate).to(`./${franchise}/${fileName}`);
  return
}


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
}, 1000);


function noConfigWarningMessage() {

  console.warn(`
  ${"\x1b[35m"}
  ******************************************  HOLD UP  *******************************************
  ${"\x1b[0m"}
  'No config.json file found, falling back to default data source from front matter:'

  ${"\x1b[33m"}
  If you are still working on your first franchise, this is normal :)

  ${"\x1b[0m"}
  If you are trying to output multiple franchises, you might need to run some checks before you progress.

  ${"\x1b[35m"}
  ******************************************  HOLD UP  *******************************************
  ${"\x1b[0m"}
  `)

}

function franchisesNotSetErrorMessage() {

  console.error(`
  ${"\x1b[31m"}
  ******************************************  WAIT  *******************************************

  ${"\x1b[0m"}
  It looks like this is your first time using Watcher on this project.

  Navigate to src/scripts/watcher/config/franchises.mjs, and add all franchises to the 'franchises' array.

  Example: const franchises = ['mg', 'suzuki', 'mazda']

  ${"\x1b[31m"}
  ******************************************  WAIT  *******************************************

  ${"\x1b[0m"}
  `)


  sh.exit(1)
}

export {compileTemplate, setDataAndRenderFromTemplate, checkIfConfigExists}
