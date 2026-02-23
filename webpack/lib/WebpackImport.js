const IncFilesInterface = require("./IncFilesInterface"),
  npm = require('npm');

class WebpackImport {
  incFiles = new IncFilesInterface();
  originalFiles = {
    js: this.incFiles.returnElement(
      "js",
      "foot",
      /src=".*?main.*\.js.*?"/
    ),
    css: this.incFiles.returnElement(
      "css",
      "head",
      /<link href=".*?styles.*\.css.*?>/
    ),
  }

  apply(compiler) {
    // When starting watch
    compiler.hooks.done.tap("Updating js bundle reference", () => {
      this.incFiles.replace(
        "css",
        "head",
        /<link href=".*?styles.*\.css.*?>/,
        '<!-- OFD -->'
      );

      this.incFiles.replace(
        "js",
        "foot",
        /<script src=".*main.*\.js"><\/script>/,
        '<script src="/webpack/tmp/dev-bundled.js"></script>'
      )
    })
  }
}

module.exports = WebpackImport