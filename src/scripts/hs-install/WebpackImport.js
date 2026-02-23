const IncFilesInterface = require("./IncFilesInterface")

class WebpackImport {
  constructor(options = { hot: false }) {
    if (options.hot) {
      this.appScript = '<script src="/jquery-bundled.js"></script><script defer src="/main-bundled.js"></script>'
    } else {
      this.appScript = '<script src="\/webpack\/tmp\/jquery-bundled\.js"><\/script><script defer src="\/webpack\/tmp\/app-bundled\.js"><\/script>'
    }
  }

  incFiles = new IncFilesInterface();

  apply(compiler) {
    // When starting watch
    compiler.hooks.done.tap("Updating js bundle reference", () => {

      this.incFiles.writeFile(
        "head",
        "webpack",
        this.appScript
      );

      this.incFiles.writeFile(
        "foot",
        "webpack",
        ''
      );

      this.incFiles.writeFile(
        "head",
        "hypersearch",
        ''
      );
      
      this.incFiles.writeFile(
          "head",
          "tinysearch",
          ''
      );

    })
  }
}

module.exports = WebpackImport
