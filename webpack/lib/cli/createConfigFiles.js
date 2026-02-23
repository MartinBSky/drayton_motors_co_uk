import fs from 'fs-extra'

import { BuildType, Options } from './getRepoOptions'

const ConfigFiles = {
	Workflow: "workflow.json",
	Webpack: "webpack.config.json",
}

/**
 * @name createWorkflowConfigFile
 * @description creates the config file for workflow task
 * @param {import('./typedefs.js').ServerOptionsType} options
 */
export function createWorkflowConfigFile(options) {
	const serverOptions = {
		// If Build Type is an Update, then the repo path will contain _build
		// Prefix is set to blank if the build type is a new build
		pathSuffix: options[Options.BuildType] === BuildType.Update ? '_build' : '',
		webServer: options[Options.WebServer]
	}

	// Stringifies the options and saves to the appropriate loaction (null, \t makes it look pretty in the file)
	fs.writeFile(ConfigFiles.Workflow, JSON.stringify(serverOptions, null, '\t'))
}

/**
 * @name createWorkflowConfigFile
 * @description creates the config file for webpack
 * @param {import('./typedefs.js').ServerOptionsType} options
 */
export function createWebpackConfigFile(options) {
	const webpackOptions = {
		proxyUrl: `localhost:${options[Options.DevPort]}`
	}

	// Stringifies the options and saves to the appropriate loaction (null, \t makes it look pretty in the file)
	fs.writeFile(ConfigFiles.Webpack, JSON.stringify(webpackOptions, null, '\t'))
}
