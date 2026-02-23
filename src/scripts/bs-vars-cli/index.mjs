import chalk from "chalk";
import sh from "shelljs";
import fetch from "node-fetch";
const variablesFilesPath = "src/scss/_variables.scss";

// imported funcs : START
import { getDesignTokensData } from "./update-vars-funcs/get-design-tokens-data.mjs";
import { promptAndReturnResult } from "./update-vars-funcs/promp-and-return-result.mjs";
import { updateColours } from "./update-vars-funcs/update-colours.mjs";
import { addOtherColours } from "./update-vars-funcs/add-other-colours.mjs";
import { updateTypeStyles } from "./update-vars-funcs/update-type-styles.mjs";
import { updateVariousStyles } from "./update-vars-funcs/update-various-styles.mjs";
import { overwriteSassMaps } from "./overwrite-sass-maps/index.mjs";
// imported funcs : END

// func calls : START
const useLegacyDataSource = process.env.npm_config_legacy !== undefined
let dataFromUrl = await getDesignTokensData(useLegacyDataSource);
if (typeof dataFromUrl === "string") {
  dataFromUrl = JSON.parse(dataFromUrl);
}
const indexOfChosenSite = await promptAndReturnResult(dataFromUrl);
const selectedSiteDesignTokens = dataFromUrl[indexOfChosenSite];

updateColours(selectedSiteDesignTokens, variablesFilesPath);
addOtherColours(selectedSiteDesignTokens, variablesFilesPath);
updateTypeStyles(selectedSiteDesignTokens, variablesFilesPath);
updateVariousStyles(selectedSiteDesignTokens, variablesFilesPath);
overwriteSassMaps(selectedSiteDesignTokens);


const successString = `
********************************************
All Done! Updated your variables.scss file
********************************************
`

sh.echo(chalk.green(successString));
// beautifyFinalResult(variablesFilesPath);
// func calls : END
