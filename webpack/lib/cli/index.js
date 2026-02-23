require = require('esm')(module /*, options*/)

/**
 * 
 * @param {import('./typedefs.js').RawCliArgs} rawArgs
 * @returns {import('./typedefs.js').CliArgs} formattedArgs
 */
function parseArgs(rawArgs) {
	let args = {
		webpack: true,
		workflow: true,
		vb: true,
	}

	if (Object.values(rawArgs).some(item => item === true)) {
		args = {
			webpack: rawArgs['--webpack'] || false,
			workflow: rawArgs['--workflow'] || false,
			vb: rawArgs['--vb'] || false
		}
	}

	return args
}

const rawArgs = require('arg')({
	// Types
	'--webpack': Boolean,
	'--workflow': Boolean,
	'--vb': Boolean,

	// Aliases
	'-wp': '--webpack',
	'-wf': '--workflow',
	'-vb': '--vb',
	'-gh': '--workflow',

	// Alts
	'--github': '--workflow',
	'--actions': '--workflow'
})

const args = parseArgs(rawArgs)

require('./cli').cli(args)
