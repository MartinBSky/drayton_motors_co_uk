import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;
import { inputGroupKeys } from "./input-group-keys.mjs";

export function updateColours(selectedSiteDesignTokens, variablesFilesPath) {
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  let coloursToInject = [];
  let updatedVarsSheet = existingVarsSheet;

  for (const [key, value] of Object.entries(selectedSiteDesignTokens[`${inputGroupKeys.colours}`])) {
    coloursToInject.push(`${camelToDash(key)}: ${value}`);
  }

  coloursToInject.forEach(replaceColourInSheet);
  sh.ShellString(updatedVarsSheet).to(variablesFilesPath);

  // funcs : START
  function replaceColourInSheet(colour) {
    const keyFromString = colour.split(":")[0].trim();
    const re = new RegExp(`\\$${keyFromString}.*`);
    const replacement = `$${colour};`;
    updatedVarsSheet = updatedVarsSheet.replace(re, replacement);
  }

  function camelToDash(str) {
    if (str != str.toLowerCase()) {
      str = str.replace(/[A-Z]/g, (m) => "-" + m.toLowerCase());
    }
    return str;
  }
  // funcs : END
}
