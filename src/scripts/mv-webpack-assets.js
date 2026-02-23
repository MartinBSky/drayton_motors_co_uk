const sh = require('shelljs');
const cheerio = require('cheerio');

const assetsHead = sh.cat('dist/assets-head.aspx').toString();
const entryPoints = ['bootstrap', 'vendor', 'fontawesome'];
let tempAssetsHeadString = assetsHead

preLoadBskScript()
entryPoints.forEach(moveScriptToFootAndUpdateTempString);
sh.ShellString(tempAssetsHeadString).to('dist/assets-head.aspx');

function moveScriptToFootAndUpdateTempString(entry) {
    const $ = cheerio.load(tempAssetsHeadString, {}, false);
    const script = $(`script[src*="${entry}"]`);
    if (script.length === 0) return;
    sh.ShellString($.html(script)).toEnd('dist/assets-foot.aspx');
    script.remove();
    tempAssetsHeadString = $.html();
}


function preLoadBskScript() {
    const $ = cheerio.load(tempAssetsHeadString, {}, false);
    const script = $(`script[src*="bskels"]`);
    if (script.length === 0) return;
    const preLoadLink = `<link rel="preload" href="${script.prop('src')}" as="script">`;
    tempAssetsHeadString = preLoadLink + $.html();
}
