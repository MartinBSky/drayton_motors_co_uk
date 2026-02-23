import sh from "shelljs"
import beautify from "js-beautify"
const beautify_css = beautify.css;

import { inputGroupKeys } from "./input-group-keys.mjs";

export function updateSpacers(selectedSiteDesignTokens, variablesFilesPath) {
    const spacersArrFromCsv = selectedSiteDesignTokens[`${inputGroupKeys.spacingScale}`].split(',')
    const firstItemIsZeroValue = spacersArrFromCsv[0] === '0' || spacersArrFromCsv[0] === '0rem' || spacersArrFromCsv[0] === '0px'

    if (!firstItemIsZeroValue) {
        spacersArrFromCsv.unshift('0rem')
    }

    let sassFromDataArray = spacersArrFromCsv.map((spacing, i) => `${i} : ${spacing.trim()},`)
    sassFromDataArray.splice(0, 0, `$spacers: (`, )
    sassFromDataArray.splice(sassFromDataArray.length, 0,');')

    const sassStringUnedited = sassFromDataArray.join('\n')
    const beautifiedStyles = beautify_css(sassStringUnedited, { indent_size: 2 })

    const regex = /\$spacers:[\s\S]*?\).*;/gm;
    const existingVarsSheet = sh.cat(variablesFilesPath).toString()
    const updatedVarsSheet = existingVarsSheet.replace(regex, beautifiedStyles)
    sh.ShellString(updatedVarsSheet).to(variablesFilesPath)
}
