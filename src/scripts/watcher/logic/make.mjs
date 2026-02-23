import sh from 'shelljs'
import matter from 'gray-matter'
import { franchises } from '../config/franchises.mjs'

// get front matter from all files
const matterFiles = sh.find('./watcher').filter((file) => {
  return file.match(/\.(aspx|ascx)$/);
});


const configObj = {}
franchises.forEach(franchise => configObj[franchise] = {})
matterFiles.forEach(makeConfigObj);
sh.ShellString(JSON.stringify(configObj)).to('src/scripts/watcher/config/config.json');

function makeConfigObj(file) {
  const matterFile = matter.read(file);
  if (Object.keys(matterFile.data).length === 0) return
  const obj = {
    path : file
  }
  if (file.includes('global')) obj.path = 'global'
  Object.assign(obj, matterFile.data)
  franchises.forEach(franchise => configObj[franchise][obj.path] = obj)
  console.log(configObj)
}