import sh from 'shelljs'
//
import { compileTemplate } from './compile-template.mjs'

async function processAllFiles() {
    const files = [...new Set([...sh.find('./watcher').map(file => file.trim()).filter(file => !file.match(/watcher-ignore|shared.aspx|global.aspx/)).filter(file => file.match(/\.aspx$|\.ascx$/))])]
    files.forEach(file => compileTemplate(file));
}

export { processAllFiles }