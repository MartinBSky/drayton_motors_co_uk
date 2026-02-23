const IncFilesInterface = require("./IncFilesInterface")

class WebpackImport {
  incFiles = new IncFilesInterface();

  apply(compiler) {
    // When starting watch
    compiler.hooks.done.tap("Updating js bundle reference", () => {

      // Comment out the CSS files
      this.incFiles.replaceMultiple(
        "css",
        "webpack",
        [
          {
            findRegex: /<link href=".*?main.*\.css.*?>/,
            replacementString: '<!-- MAIN:OFD -->'
          },
          {
            findRegex: /<link href=".*?vendor.*\.css.*?>/,
            replacementString: '<!-- VENDOR:OFD -->'
          },
        ]
      )

      // Import the bundle, and comment out vendor css
      this.incFiles.replaceMultiple("js", "webpack", [
        {
          findRegex: /<script src=".*vendor.*\.js"><\/script>/,
          replacementString: '<!-- VENDOR:OFD -->'
        },
        {
          findRegex: /<script src=".*main.*\.js"><\/script>/,
          replacementString: '<script src="/webpack/tmp/dev-bundled.js"></script>'
        }
      ])
    })
  }
}

module.exports = WebpackImport