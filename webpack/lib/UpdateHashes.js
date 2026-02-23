const IncFilesInterface = require("./IncFilesInterface"),
  fse = require("fs-extra");

class UpdateHashes {
  incFiles = new IncFilesInterface();

  apply(compiler) {
    compiler.hooks.done.tap("Updating js and css bundle references", () => {
      const manifest = fse.readJsonSync("./dist/manifest.json");
      
      // Replace css file references to built new css file names
      this.incFiles.replaceMultiple(
        "css",
        "head",
        [
          {
            findRegex: /<link href=".*?main.*\.css.*?"*?>|<!-- MAIN:OFD -->/,
            replacementString: `<link href="/dist/${manifest["main.css"]}" rel="stylesheet" media="all">`
          },
          {
            findRegex: /<link href=".*?vendor.*\.css.*?"*?>|<!-- VENDOR:OFD -->/,
            replacementString: `<link href="/dist/${manifest["vendor.css"]}" rel="stylesheet" media="all">`
          }
        ]
      )

      // Replace Js file references to new built js file names
      this.incFiles.replaceMultiple(
        "js",
        "foot",
        [
          {
            findRegex: /<script src=".*main.*\.js"><\/script>|<script src="\/webpack\/tmp\/dev-bundled\.js"><\/script>/,
            replacementString: `<script src="/dist/${manifest["main.js"]}"></script>`
          },
          {
            findRegex: /<script src=".*vendor.*\.js"><\/script>|<!-- VENDOR:OFD -->/,
            replacementString: `<script src="/dist/${manifest["vendor.js"]}"></script>`
          }
        ]
      )
    })
  }
}

module.exports = UpdateHashes
