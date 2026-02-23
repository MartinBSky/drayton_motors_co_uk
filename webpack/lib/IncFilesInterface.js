fse = require("fs-extra");

class IncFilesInterface {
  files = {
    js: {
      head: "./inc/js/js-head.aspx",
      foot: "./inc/js/js-foot.aspx"
    },
    css: {
      head: "./inc/css/css-head.aspx"
    }
  }

  replace(fileType, position, matchRegex, newString) {
    const filePath = this.files[fileType][position];

    fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err);

      const regex = new RegExp(matchRegex, "g");
      const result = data.replace(regex, newString)

      fse.writeFile(filePath, result, "utf8", err => {
        if (err) return console.log(err);
      })
    })
  }

  returnElement(fileType, position, matchRegex) {
    const filePath = this.files[fileType][position];

    fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err);

      const regex = new RegExp(matchRegex, "g");
      const result = data.match(regex);

      return result;
    })
  }
}

module.exports = IncFilesInterface;