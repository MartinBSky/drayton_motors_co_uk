import { existsSync, readFileSync } from 'fs';

function checkForWebConfigAndReturnAsAnArrayOfLines() {

    const testForExistenceOfWebConfig = existsSync('web.config')

    if (!testForExistenceOfWebConfig) {
      console.error('\x1b[31m%s\x1b[0m', `***ERROR***\nweb.config not found in the root where this script was run.\nAre you sure you are in the project root and have your copy of the site Vanilla files?`)
      process.exit(1)
    }

    const webConfig = readFileSync('web.config', 'utf8')

    return webConfig.split('\n')

  }

export { checkForWebConfigAndReturnAsAnArrayOfLines }