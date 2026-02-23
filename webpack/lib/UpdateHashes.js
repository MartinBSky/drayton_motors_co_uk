const IncFilesInterface = require("./IncFilesInterface"),
  fse = require("fs-extra");

class UpdateHashes {
  incFiles = new IncFilesInterface();

  apply(compiler) {
    compiler.hooks.done.tap("Updating js and css bundle references", () => {
      const manifest = fse.readJsonSync("./dist/manifest.json");

      // Replace file references to built css new file name
      this.incFiles.replace(
        "css",
        "head",
        /<link href=".*?styles.*\.css.*?"*?>|<!-- OFD -->/,
        `<link href="/dist/${manifest["main.css"]}" rel="stylesheet" media="all">`
      );

      // Replace file references to built new main js file names
      this.incFiles.replace(
        "js",
        "foot",
        /<script src=".*main.*\.js"><\/script>|<script src="\/webpack\/tmp\/dev-bundled\.js"><\/script>/,
        `<script src="/dist/${manifest["main.js"]}"></script>`
      );
    })
  }
}

module.exports = UpdateHashes
