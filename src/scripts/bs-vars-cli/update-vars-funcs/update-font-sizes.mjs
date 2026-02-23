import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;
import { inputGroupKeys } from "./input-group-keys.mjs";

export function updateFontSizes(selectedSiteDesignTokens, variablesFilesPath) {
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  let fontSizesToInject = [];
  let updatedVarsSheet = existingVarsSheet;
  const fontSizesAsArr = Object.values(
    selectedSiteDesignTokens [`${inputGroupKeys.headingsTypeScale}`]
  );
  fontSizesAsArr.forEach((size, i) => {
    matchAndUpdateBSFontSizeVariable(size, i)
  })

  function matchAndUpdateBSFontSizeVariable(size, i) {
    const fontSizeKey = `h${i + 1}-font-size`;
    const fontSizeValue = `${size.trim()}`;
    const fontSizeString = `${fontSizeKey}: ${fontSizeValue};`;
    const regex = new RegExp(`^[$]${fontSizeKey}:.*`, "gm");
    updatedVarsSheet = updatedVarsSheet.replace(regex, `$${fontSizeString}`)
}

sh.ShellString(updatedVarsSheet).to(variablesFilesPath)


}
