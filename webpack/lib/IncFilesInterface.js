const fse = require("fs-extra");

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

  // @name: replace
  // @description: Takes the file type and replaces a string in it
  // @rgs:
  // fileType: "js" | "css" - Javascript or CSS file
  // placement: "head" | "foot" - Header or footer placement
  // matchRegex: Regex for matching
  // newString: String to replace the regex string
  async replace(fileType, placement, matchRegex, newString) {
    const filePath = this.files[fileType][placement];

    return fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err);

      const regex = new RegExp(matchRegex, "g");
      const result = data.replace(regex, newString);

      return fse.writeFile(filePath, result, "utf8", err => {
        if (err) return console.log(err);
      })
    })
  }

  // @name: replaceMultiple
  // @description: Takes the file type and replaces multiple strings in it
  // @rgs:
  // fileType: "js" | "css" - Javascript or CSS file
  // placement: "head" | "foot" - Header or footer placement
  // replacements: { regex: Regex; newString: String }[] - Array of objects with regex and replacement strings
  async replaceMultiple(fileType, placement, replacements) {
    const filePath = this.files[fileType][placement];

    return fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err);
      
      let updatedFile = data;

      for (const replacement of replacements) {
        updatedFile = updatedFile.replace(replacement.regex, replacement.newString);
      };

      return fse.writeFile(filePath, updatedFile, "utf8", err => {
        if (err) return console.log(err);
      });

    })
  }

  // @name: returnElement
  // @description: Returns the value of the regex matched string in the inc files
  // @args
  // fileType: "js" | "css" - Javascript or CSS file
  // placement: "head" | "foot" - Header or footer placement
  // matchRegex: Regex for matching
  returnElement(fileType, placement, matchRegex) {
    const filePath = this.files[fileType][placement];

    fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err);

      const regex = new RegExp(matchRegex, "g");
      const result = data.match(regex);

      return result;
    })
  }
}

module.exports = IncFilesInterface;