import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;
import { inputGroupKeys } from "./input-group-keys.mjs";

export function addOtherColours(selectedSiteDesignTokens, variablesFilesPath) {
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  const otherColorsArr = selectedSiteDesignTokens[`${inputGroupKeys.otherColours}`]
  let coloursToInject = [];
  let updatedVarsSheet = existingVarsSheet;

  otherColorsArr.forEach((color) => {
    const [key, value] = Object.entries(color)[0]
    coloursToInject.push(`${camelToDash(key)}: ${value}`);
  })


  coloursToInject.forEach(replaceColourInSheet);
  coloursToInject.forEach(updateThemeColours);
  sh.ShellString(updatedVarsSheet).to(variablesFilesPath);

  // funcs : START
  function replaceColourInSheet(colour) {
    const re = new RegExp(`(.*scss-docs-end theme-color-variables.*)`);
    const replacement = `$${colour};`;
    updatedVarsSheet = updatedVarsSheet.replace(re, `\t${replacement}\n$1`);
  }

  function updateThemeColours(colour) {
    const colourEdited = colour.replace(/:.*/, "")
    const re = new RegExp(`(.*\\$theme-colors:.*)`);
    const replacement = `"${colourEdited}" : $${colourEdited},`;
    updatedVarsSheet = updatedVarsSheet.replace(re, `$1\n${replacement}`);
  }

  function camelToDash(str) {
    if (str != str.toLowerCase()) {
      str = str.replace(/^[A-Z]/g, (m) => m.toLowerCase());
      str = str.replace(/[A-Z]/g, (m) => "-" + m.toLowerCase());
    }
    return str;
  }
}
