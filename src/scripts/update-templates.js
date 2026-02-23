const sh = require("shelljs");
sh.config.silent = true;
const templates = sh.cat("inc/bluesky-elements/templates.aspx").sed(/.*\/(.*).(?:html|aspx).*/g, "$1").toString();
const templatesArray = templates.split('\n').filter(t => t !== '\r' && t !== '' && !t.includes('custom-templates'))
sh.ShellString(JSON.stringify(templatesArray)).to("src/js/app/bluesky-elements/base/templates.json")
