// Description: Used to remove breaking config options in the `ThisSite.config` and `web.config` files

import fs from 'fs-extra'

export function setupVbConfigFiles() {
  setupMinifierOptions()
  removeErrorsModule()
}

function setupMinifierOptions() {
  fs.readFile('ThisSite.config', 'utf8', (err, data) => {
    if (err) {
      throw err
    }
    
    const newThisSite = data.replace(
      /(key="bypass(?:Js|Css)Minifier" value=")(false)(")/g,
      "$1true$3"
    )

    fs.writeFile('ThisSite.config', newThisSite)
  })
}

function removeErrorsModule() {
  fs.readFile('web.config', 'utf8', (err, data) => {
    if (err) {
      throw err
    }
    
    const newWebConfig = data.replace(
      /<\/?httpErrors[^]*\/httpErrors>\n*\s*/gm,
      ""
    );
    
    fs.writeFile('web.config', newWebConfig)
  })
}