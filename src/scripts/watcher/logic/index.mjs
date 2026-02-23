import sh from 'shelljs'
import chokidar from 'chokidar'
import { compileTemplate } from '../modules/compile-template.mjs'

chokidar.watch('./watcher', {
  // Ignore franchise-specific includes
  // Then use this directory to store any code not shared between franchises
  // ignored: '**/inc/**/*',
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
}, 1000);

