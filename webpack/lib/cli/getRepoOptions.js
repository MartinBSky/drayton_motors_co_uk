
/**
 * @enum {String} Cli Options
 */
export const Options = {
	DevPort: 'DEVPORT',
	WebServer: 'WEB_SERVER',
	BuildType: 'BUILD_TYPE',
	RunVbConfig: 'RUN_VB_CONFIG',
}

/**
 * @enum {String} Server ID
 */
export const Server = {
	Web1: "WEB1",
	Web2: "WEB2",
	Web3: "WEB3",
	Dev1: "DEV1",
}

/**
 * @enum {String} Build type ID
 */
export const BuildType = {
	New: "NEW",
	Update: "UPDATE"
}

/**
 * @type { import('./typedefs.js').PromptPropertiesType[] }
 */
const webpackPrompts = [
	{
		type: "number",
		name: Options.DevPort,
		message: "What port is your site hosted on?",
		default: 1337
	}
]

/**
 * @type {import('./typedefs.js').PromptPropertiesType[]}
 */
const workflowPrompts = [
	{
		type: "list",
		name: Options.WebServer,
		message: "Which server will this site run on?",
		default: Server.Web1,
		choices: [
			{
				name: "Web 1",
				value: Server.Web1,
			},
			{
				name: "Web 2",
				value: Server.Web2,
			},
			{
				name: "Web 3",
				value: Server.Web3,
			},
		]
	},
	{
		type: "list",
		name: Options.BuildType,
		message: "What type of build is this?",
		default: BuildType.New,
		choices: [
			{
				name: "New",
				value: BuildType.New,

			},
			{
				name: "Update",
				value: BuildType.Update
			}
		]
	},
]

/**
 * @type { import('./typedefs.js').PromptPropertiesType[] }
 */
const vbPrompts =  [
	{
		type: "confirm",
		name: Options.RunVbConfig,
		message: "Would you like to setup vb files for local development?",
		default: true
	}
]

/**
 * @name getPromptOptions
 * @description Create an array of the prompt objects
 * @param {import('./typedefs.js').CliArgs} args
 * @returns { import('./typedefs.js').PromptPropertiesType[] }
 */
export function getPromptOptions(args) {
	let promptOptions = []

	if (args.workflow) {
		promptOptions.push(...workflowPrompts)
	}
	if (args.webpack) {
		promptOptions.push(...webpackPrompts)
	}
	if (args.vb) {
		promptOptions.push(...vbPrompts)
	}

	return promptOptions
}
