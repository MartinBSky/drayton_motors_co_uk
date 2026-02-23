import sh from 'shelljs'
import matter from 'gray-matter'
import { franchises } from '../config/franchises.mjs'

const matterFiles = sh.find('./watcher').filter((file) => file.match(/\.(aspx|ascx)$/));
const matterCache = {}
let config = null;
let configHasChanged = false;

try {
    config = JSON.parse(sh.cat('src/scripts/watcher/config/config.json').toString());
  } catch (error) {
    console.error(chalk.red('Error parsing config.json : ', error));
}

matterFiles.forEach(addToCache);
Object.keys(matterCache).forEach(checkForNewProperties)
Object.keys(config[franchises[0]]).forEach(path => checkForUnusedProperties(path))

function addToCache(file) {
    const matterFile = matter.read(file);
    if (Object.keys(matterFile.data).length !== 0) {
        const path = file === 'watcher/global.aspx' ? 'global' : file
        matterCache[path] = matterFile.data
    }
}

function checkForNewProperties(path) {
        const existsInConfig = config[franchises[0]][path] ? true : false
        if (! existsInConfig) {
            config[franchises[0]][path] = matterCache[path]
            configHasChanged = true
        } else {
            Object.keys(matterCache[path]).forEach(key => {
                if (! config[franchises[0]][path][key]) {
                    addNewPropertiesToConfig(key, path)
                }
            })
        }
}



function checkForUnusedProperties(path) {

    Object.keys(config[franchises[0]][path]).forEach(key => {
        if (! matterCache[path][key] && key !== 'path') {
            console.log('deleting property', key)
            franchises.forEach(franchise => delete config[franchise][path][key])
            configHasChanged = true
            // delete config[franchises[0]][path][key]
        }
    })
}

function addNewPropertiesToConfig(key, path) {
    console.log('adding new property', key)
    franchises.forEach(franchise => config[franchise][path][key] = matterCache[path][key])
    configHasChanged = true
}

if (configHasChanged) {
    sh.ShellString(JSON.stringify(config)).to('src/scripts/watcher/config/config.json')
}


