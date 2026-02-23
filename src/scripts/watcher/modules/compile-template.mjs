import sh from 'shelljs'
import matter from 'gray-matter'
import { franchises } from '../config/franchises.mjs'
import { setDataAndRenderFromTemplate } from './set-data-and-render-template.mjs'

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

export { compileTemplate }