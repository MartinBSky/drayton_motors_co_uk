import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;
import { inputGroupKeys } from "./input-group-keys.mjs";

export function updateDisplaySizes(selectedSiteDesignTokens, variablesFilesPath) {


  const displaySizesAsArr = Object.values(
    selectedSiteDesignTokens[`${inputGroupKeys.displayTypeScale}`]
  ).map((spacing, i) => `${i} : ${spacing.trim()},`);

  displaySizesAsArr.splice(0, 0, `$display-font-sizes: (`, )
  displaySizesAsArr.splice(displaySizesAsArr.length, 0,');')

  const sassStringUnedited = displaySizesAsArr.join('\n')
  const beautifiedStyles = beautify_css(sassStringUnedited, { indent_size: 2 })


  const regex = /\$display-font-sizes:[\s\S]*?\).*;/gm;
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  const updatedVarsSheet = existingVarsSheet.replace(regex, beautifiedStyles)
  sh.ShellString(updatedVarsSheet).to(variablesFilesPath)
}
