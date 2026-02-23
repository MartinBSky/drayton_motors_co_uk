const sh = require('shelljs');
const cheerio = require('cheerio');

const assetsHead = sh.cat('dist/assets-head.aspx').toString();
const entryPoints = ['bootstrap', 'vendor', 'fontawesome'];
let tempAssetsHeadString = assetsHead

splitBSStyles()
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

function splitBSStyles() {
    const $ = cheerio.load(tempAssetsHeadString, {}, false);
    const bootstrapStyles = $('link[href*="bootstrap"]');
    if (bootstrapStyles.length === 0) return;
    const filename = bootstrapStyles.prop('href').split('/').pop();
    const fullBsStyles = sh.cat(`dist/${filename}`).toString();
    const re = /(\/\*!.*?split custom start.*?\*\/.*\/\*!.*?split custom end.*?\*\/)/g;
    const match = re.exec(fullBsStyles);
    if (!match) return;
    const editedBsStyles = fullBsStyles.replace(match[1], '');
    const customBsStyles = match[1]
    sh.ShellString(editedBsStyles).to(`dist/${filename}`);
    sh.ShellString(customBsStyles).to(`dist/custom-${filename}`);
    bootstrapStyles.remove();
    const preLoadLink = `<link rel="preload" href="/dist/${filename}" as="style">`;
    const preloadedStyles = `<link href="/dist/${filename}" rel="stylesheet"></link>`
    const customStylesTag = `<link rel="stylesheet" href="/dist/custom-${filename}">`;
    tempAssetsHeadString = preLoadLink + preloadedStyles + $.html() + customStylesTag;
}