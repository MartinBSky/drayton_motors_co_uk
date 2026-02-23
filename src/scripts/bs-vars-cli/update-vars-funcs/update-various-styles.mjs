import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;

export function updateVariousStyles(selectedSiteDesignTokens, variablesFilesPath) {
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  let updatedVarsSheet = existingVarsSheet;

  const arrOfRelevantFieldSets = [
    "border-color",
    "border-radius",
    "border-radius-sm",
    "border-radius-lg",
    "border-radius-pill",
    "input-btn-padding-y",
    "input-btn-padding-x",
    "input-btn-padding-y-sm",
    "input-btn-padding-x-sm",
    "input-btn-font-size-sm",
    "input-btn-padding-y-lg",
    "input-btn-padding-x-lg",
    "input-btn-font-size-lg",
    "input-btn-border-width",
    "input-btn-font-family",
    "input-btn-font-size",
    "input-btn-line-height",
    "link-color",
    "link-decoration",
    "link-shade-percentage",
    "link-hover-color",
    "link-hover-decoration",
    "hr-color",
  ];

  arrOfRelevantFieldSets.forEach(updateByFieldSet);

  function updateByFieldSet(fieldSet) {
    const x = Object.keys(selectedSiteDesignTokens);
    const dataToUse = x.find((key) => fieldSet === key);
    if (dataToUse) {
      const replacement = dataToUse.includes("font-family")
      ? `$${dataToUse}: "${selectedSiteDesignTokens[dataToUse]}";`
      : `$${dataToUse}: ${selectedSiteDesignTokens[dataToUse]};`;
      const re = new RegExp(`\\$${dataToUse}:.*`, "gm");
      updatedVarsSheet = updatedVarsSheet.replace(re, replacement);
    }
  }

  sh.ShellString(updatedVarsSheet).to(variablesFilesPath);
}
