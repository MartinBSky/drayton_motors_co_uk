import { checkForWebConfigAndReturnAsAnArrayOfLines } from './modules/checkForWebConfigAndReturnAsAnArrayOfLines.mjs'
import { setForLocalDevelopmentAndReturnAsAnArrayOfLines } from './modules/setForLocalDevelopmentAndReturnAsAnArrayOfLines.mjs'
import { formatAndWriteWebConfig } from './modules/formatAndWriteWebConfig.mjs'


const webConfigAsAnArrayOfLines = checkForWebConfigAndReturnAsAnArrayOfLines()
const webConfigEditedForLocalDevelopment = setForLocalDevelopmentAndReturnAsAnArrayOfLines(webConfigAsAnArrayOfLines)
formatAndWriteWebConfig(webConfigEditedForLocalDevelopment)
process.exit(0)

