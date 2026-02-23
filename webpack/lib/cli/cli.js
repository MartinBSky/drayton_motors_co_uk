import inquirer from 'inquirer'

import { Options, getPromptOptions } from "./getRepoOptions";
import { setupVbConfigFiles } from "./configSetup";
import { createWebpackConfigFile, createWorkflowConfigFile } from "./createConfigFiles";

export async function cli(args) {
	const prompts = getPromptOptions(args)
	const options = await inquirer.prompt(prompts)

	runSetup(options)
}

async function runSetup(options) {
	if (options[Options.RunVbConfig]) {
		setupVbConfigFiles()
	}
	if (options[Options.WebServer] && options[Options.BuildType]) {
		createWorkflowConfigFile(options)
	}
	if (options[Options.DevPort]) {
		createWebpackConfigFile(options)
	}
}