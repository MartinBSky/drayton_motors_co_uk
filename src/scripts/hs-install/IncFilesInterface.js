/**
 * @typedef IncFileType 
 * @type { "js" | "css" | "head"| "webpack" }
 */

/**
 * @typedef IncFilePlacement 
 * @type { "head" | "foot" | "webpack" }
 */


/**
 * @typedef IncFileType
 * @type {String}
 * @property {RegExp} findRegex - Replacement string to find
 * @property {string} replacementString - String to be replaced
 */

/**
 * @typedef IncFileReplacementMap
 * @type {object}
 * @property {RegExp} findRegex - Replacement string to find
 * @property {string} replacementString - String to be replaced
 */

const fse = require("fs-extra")

class IncFilesInterface {
  files = {
    css: {
      head: "./inc/css/css-head.aspx",
      foot: "./inc/css/css-foot.aspx",
    },
    foot: {
      webpack: "./inc/foot/webpack.aspx"
    },
    head: {
      webpack: "./inc/head/webpack.aspx",
      hypersearch: "./inc/head/hypersearch.aspx",
      tinysearch: "./inc/head/tinysearch.aspx",
    },
    js: {
      head: "./inc/js/js-head.aspx",
      foot: "./inc/js/js-foot.aspx",
    },
  }

  /**
   * Takes the file type and replaces a string in it
   * @param {IncFileType} fileType 
   * @param {IncFilePlacement} placement 
   * @param {RegExp} matchRegex 
   * @param {String} newString 
   * @returns {void}
   */
  async replace(fileType, placement, matchRegex, newString) {
    const filePath = this.__getFilePath(fileType, placement)

    return fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err)

      const regex = new RegExp(matchRegex, "g")
      const result = data.replace(regex, newString)

      return fse.writeFile(filePath, result, "utf8", err => {
        if (err) return console.log(err)
      })
    })
  }

  /**
   * Replaces multiple strings in an inc file
   * @param {IncFileType} fileType
   * @param {IncFilePlacement} placement
   * @param {IncFileReplacementMap[]} replacements
   * @returns {void}
   */
  async replaceMultiple(fileType, placement, replacements) {
    const filePath = this.__getFilePath(fileType, placement)

    return fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err)

      let updatedFile = data

      for (const replacement of replacements) {
        updatedFile = updatedFile.replace(replacement.findRegex, replacement.replacementString)
      }

      return fse.writeFile(filePath, updatedFile, "utf8", err => {
        if (err) return console.log(err)
      })

    })
  }

  /**
   * 
   * @param {IncFileType} fileType 
   * @param {IncFilePlacement} placement 
   * @param {String} content 
   */
  async writeFile(fileType, placement, content) {
    const filePath = this.__getFilePath(fileType, placement)

    fse.writeFile(filePath, content, "utf8", err => {
      if (err) return console.log(err)
    })
  }

  /**
   * Returns the value of the regex matched string in the inc files
   * @param {IncFileType} fileType 
   * @param {IncFilePlacement} placement
   * @param {RegExp} matchRegex 
   * @returns {void}
   */
  returnElement(fileType, placement, matchRegex) {
    const filePath = this.__getFilePath(fileType, placement)

    fse.readFile(filePath, "utf8", (err, data) => {
      if (err) return console.log(err)

      const regex = new RegExp(matchRegex, "g")
      const result = data.match(regex)

      return result
    })
  }

  /**
   * 
   * @param {IncFileType} fileType 
   * @param {IncFilePlacement} placement 
   * @returns 
   */
  __getFilePath(fileType, placement) {
    return this.files[fileType][placement]
  }
}

module.exports = IncFilesInterface