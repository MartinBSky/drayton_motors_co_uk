import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;

export function updateTypeStyles(selectedSiteDesignTokens, variablesFilesPath) {
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  let updatedVarsSheet = existingVarsSheet;

  const arrOfRelevantFieldSets = [
    "font-family-sans-serif",
    "font-size-root",
    "font-size-base",
    "font-size-sm",
    "font-size-lg",
    "font-weight-base",
    "line-height-sm",
    "line-height-base",
    "line-height-lg",
    "lead-font-size",
    "lead-font-weight",
    "lead-line-height",
    "lead-color",
    "small-font-size",
    "text-muted",
    "headings-margin-bottom",
    "headings-font-family",
    "headings-font-weight",
    "headings-line-height",
    "headings-color",
    "display-font-weight",
    "display-line-height",
    "display-color",
  ];

  arrOfRelevantFieldSets.forEach(updateByFieldSet);

  function updateByFieldSet(fieldSet) {
    const x = Object.keys(selectedSiteDesignTokens);
    const dataToUse = x.find((key) => fieldSet === key);
    if (dataToUse) {

      let replacement;

      if (dataToUse === "font-family-sans-serif") {
        replacement = `$${dataToUse}: "${selectedSiteDesignTokens[dataToUse]}", system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial, "Noto Sans", "Liberation Sans", sans-serif, "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", "Noto Color Emoji";`;
      } else if (dataToUse !== "font-family-sans-serif" && dataToUse.includes("font-family")) {
        replacement = `$${dataToUse}: "${selectedSiteDesignTokens[dataToUse]}";`;
      } else {
        replacement = `$${dataToUse}: ${selectedSiteDesignTokens[dataToUse]};`;
      }

      const re = new RegExp(`\\$${dataToUse}:.*`, "gm");
      updatedVarsSheet = updatedVarsSheet.replace(re, replacement);
    }
  }

  sh.ShellString(updatedVarsSheet).to(variablesFilesPath);
}
