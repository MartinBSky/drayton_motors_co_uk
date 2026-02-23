const sh = require('shelljs');
const cheerio = require('cheerio');
const CleanCSS = require('clean-css');
const minify = require('html-minifier').minify;

const x = sh.find('inc/bluesky-elements').filter(file => { return file.match(/\.html$/); });
const stylesDest = 'inc/css/bsk-inline-styles.aspx';
let stylesString = ''

const templateMinifyOptions = {
    collapseWhitespace: true,
    removeComments: true,
}

x.forEach(grabStyles);
const output = new CleanCSS({}).minify(stylesString);
const stylesToInject = `<style>
${output.styles}
</style>
`
sh.ShellString(stylesToInject).to(stylesDest);


function grabStyles(f) {
    const $ = cheerio.load(sh.cat(f).toString(), {}, false);
    const styles = $('style').html();
    if (!styles) return;
    stylesString += styles;
    $('style').remove();
    sh.ShellString(minify($.html(), templateMinifyOptions)).to(f);
}

