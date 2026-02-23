import inquirer from "inquirer";
const prompt = inquirer.createPromptModule();

export async function promptAndReturnResult(dataFromUrl) {
  const arrOfSiteNames = dataFromUrl.map((item) => item.sitename);
  const indexOfChosenSite = await prompt([
    {
      type: "list",
      name: "sitename",
      message: "Choose a site to pull from",
      choices: arrOfSiteNames,
    },
  ]).then((answers) => {
    const indexToReturn = Object.keys(answers).map((key) =>
      arrOfSiteNames.indexOf(answers[key])
    )[0];
    return indexToReturn;
  });
  return indexOfChosenSite;
}
