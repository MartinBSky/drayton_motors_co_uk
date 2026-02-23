import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;

export function beautifyFinalResult(variablesFilesPath) {
  const existingVarsSheet = sh.cat(variablesFilesPath).toString();
  let updatedVarsSheet = beautify_css(existingVarsSheet, { indent_size: 2 });
  sh.ShellString(updatedVarsSheet).to(variablesFilesPath);
}
