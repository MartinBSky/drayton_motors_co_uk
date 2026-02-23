import inquirer from "inquirer";
const prompt = inquirer.createPromptModule();

export async function promptAndReturnResult() {
  const x = await prompt([
    {
      type: "list",
      name: "choice",
      message: "What type of Codeweavers API Set up do you want for the used vehcile details pages?",
      choices: ['Standard', 'AutoTransact'],
    },
  ]).then((answers) => {
    return answers.choice
  });
  return x;
}

