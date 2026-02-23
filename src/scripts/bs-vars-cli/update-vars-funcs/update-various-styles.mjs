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
    "input-padding-y",
    "input-padding-x",
    "input-font-family",
    "input-font-size",
    "input-font-weight",
    "input-line-height",
    "input-bg",
    "input-disabled-bg",
    "input-disabled-border-color",
    "input-color",
    "input-border-color",
    "input-border-width",
    "input-box-shadow",
    "input-border-radius",
    "input-border-radius-sm",
    "input-border-radius-lg",
    "input-focus-bg",
    "input-focus-border-color",
    "input-focus-color",
    "input-focus-width",
    "input-focus-box-shadow",
    "input-placeholder-color",
    "input-plaintext-color",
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
