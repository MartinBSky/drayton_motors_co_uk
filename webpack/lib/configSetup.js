// Description: Used to remove breaking config options in the `ThisSite.config` and `web.config` files

const fs = require('fs-extra')

// Track if files have changed
let filesChanged = false

// Update the thissite config
fs.readFile('ThisSite.config', 'utf8', (err, data) => {
  if (err) {
    throw err;
  }

  // For checking if values are present
  const bypassMinifierPresentRegex = /(key="bypass(?:Js|Css)Minifier" value=")(.*)(")/g
  
  // For checking if values are set to incorrect values
  const bypassMinifierFalseRegex = /(key="bypass(?:Js|Css)Minifier" value=")(false)(")/g


  let newThisSite = data

  // If the records are not present
  if (!bypassMinifierPresentRegex.test(newThisSite)) {
    newThisSite = newThisSite.replace(
      /(<\/appSettings>)/,
      `
      <add key="bypassCssMinifier" value="true" />
      <add key="bypassJsMinifier" value="true" />
$1`
    )
    
    filesChanged = true
    console.log("cfgSetup: Added bypass minifiers - ThisSite.config")

  // Otherwise check if the values are incorrectly set
  } else if (bypassMinifierFalseRegex.test(newThisSite)) {
    newThisSite = newThisSite.replace(
      bypassMinifierFalseRegex,
      "$1true$3"
    )
    
    filesChanged = true
    console.log("cfgSetup: Set Js|Css bypass minifiers to true - ThisSite.config")
  }

  fs.writeFile('ThisSite.config', newThisSite)
})

fs.readFile('web.config', 'utf8', (err, data) => {
  if (err) {
    throw err;
  }

  const httpErrorsQuery = /<\/?httpErrors[^]*\/httpErrors>\n*\s*/gm
  const customErrorsQuery = /(<\/?customErrors.*mode=["'])((?!Off).*)(["']\>)/g
  
  let newWebConfig = data

  if (httpErrorsQuery.test(newWebConfig)) {
    newWebConfig = newWebConfig.replace(
      httpErrorsQuery,
      ""
    )
    
    filesChanged = true
    console.log("cfgSetup: Removed HttpErrors module - web.config")
  }

  if (customErrorsQuery.test(newWebConfig)) {
    newWebConfig.replace(
      customErrorsQuery,
      "$1Off$3"
    )

    filesChanged = true
    console.log("cfgSetup: Set customErrors module mode to Off - web.config")
  }
  

  fs.writeFile('web.config', newWebConfig)
})

!filesChanged && console.log('cfgSetup: Config seems to already be correct')
