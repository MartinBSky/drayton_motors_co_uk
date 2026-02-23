import chalk from "chalk";
import sh from "shelljs";
import fetch from "node-fetch";
const variablesFilesPath = "src/scss/_variables.scss";

// imported funcs : START
import { getDesignTokensData } from "./update-vars-funcs/get-design-tokens-data.mjs";
import { promptAndReturnResult } from "./update-vars-funcs/promp-and-return-result.mjs";
import { updateSpacers } from "./update-vars-funcs/update-spacers.mjs";
import { updateColours } from "./update-vars-funcs/update-colours.mjs";
import { addOtherColours } from "./update-vars-funcs/add-other-colours.mjs";
import { beautifyFinalResult } from "./update-vars-funcs/beautify-final-result.mjs";
import { updateFontSizes } from "./update-vars-funcs/update-font-sizes.mjs";
import { updateDisplaySizes } from "./update-vars-funcs/update-display-sizes.mjs";
import {updateTypeStyles} from "./update-vars-funcs/update-type-styles.mjs";
import {updateVariousStyles} from "./update-vars-funcs/update-various-styles.mjs";
// imported funcs : END

// func calls : START
let dataFromUrl = await getDesignTokensData();
if (typeof dataFromUrl === "string") {
    dataFromUrl = JSON.parse(dataFromUrl);
  }
// const dataFromUrl = JSON.parse(sh.cat("./data/data.json").toString());
const indexOfChosenSite = await promptAndReturnResult(dataFromUrl);
const selectedSiteDesignTokens = dataFromUrl[indexOfChosenSite];
updateSpacers(selectedSiteDesignTokens, variablesFilesPath);
updateColours(selectedSiteDesignTokens, variablesFilesPath);
addOtherColours(selectedSiteDesignTokens, variablesFilesPath);
updateFontSizes(selectedSiteDesignTokens, variablesFilesPath);
updateDisplaySizes(selectedSiteDesignTokens, variablesFilesPath);
updateTypeStyles(selectedSiteDesignTokens, variablesFilesPath);
updateVariousStyles(selectedSiteDesignTokens, variablesFilesPath);

const successString = `
********************************************
All Done! Updated your variables.scss file
********************************************
`

sh.echo(chalk.green(successString));
// beautifyFinalResult(variablesFilesPath);
// func calls : END
