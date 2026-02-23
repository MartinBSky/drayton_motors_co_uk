import sh from 'shelljs'
import { compileTemplate } from './index.mjs'
import {checkIfConfigExists} from './index.mjs'
const config = checkIfConfigExists()

function processAllFiles() {
    const files = [...sh.find('./watcher').filter(file => !file.match(/watcher-ignore|shared.aspx/)).filter(file => file.match(/\.aspx$|\.ascx$/))]
    files.forEach(file => compileTemplate(file, config));
    sh.exit(0)
}

processAllFiles();