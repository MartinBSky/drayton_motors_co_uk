const IncFilesInterface = require("./IncFilesInterface");

class UpdateHashes {
  incFiles = new IncFilesInterface();

  apply(compiler) {
    compiler.hooks.done.tap("Updating js and css bundle references", () => {
      const manifest = fse.readJsonSync("./dist/manifest.json");

      // Replace file references to new file names
      this.incFiles.replace(
        "css",
        "head",
        /<link href=".*?styles.*\.css.*?"*?>|<!-- OFD -->/,
        `<link href="/dist/${manifest["main.css"]}" rel="stylesheet" media="all">`
      );

      this.incFiles.replace(
        "js",
        "foot",
        /src=".*?main.*\.js.*?"|src="\/webpack\/tmp\/dev-bundled.js"/,
        `src="/dist/${manifest["main.js"]}"`
      );
    })
  }
}

module.exports = UpdateHashes
