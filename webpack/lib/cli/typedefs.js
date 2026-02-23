/**
 * @typedef RawCliArgs
 * @property {Boolean} --webpack
 * @property {Boolean} --workflow
 * @property {Boolean} --vb
 */

/**
 * @typedef CliArgs
 * @property {Boolean} webpack
 * @property {Boolean} workflow
 * @property {Boolean} vb
 */

/**
 * @typedef ServerOptionsType
 * @type {Object}
 * @property {String} webServer
 * @property {String} buildType
 * @property {Number} devPort
 */

/**
 * @typedef PromptPropertiesType
 * @type {Object}
 * @property {PromptTypes} type - Type of the prompt.Defaults: input
 * @property {String} name - The name to use when storing the answer in the answers hash.If the name contains periods, it will define a path in the answers hash.
 * @property {(String | Function)} message - The question to print.If defined as a function, the first parameter will be the current inquirer session answers.Defaults to the value of name(followed by a colon).
 * @property {(String | Number | Boolean | Array | Function)} default - Default value(s) to use if nothing is entered, or a function that returns the default value(s).If defined as a function, the first parameter will be the current inquirer session answers.
 * @property {Object[] | Function} choices - Choices array or a function returning a choices array.If defined as a function, the first parameter will be the current inquirer session answers.Array values can be simple numbers, strings, or objects containing a name(to display in list), a value(to save in the answers hash), and a short(to display after selection) properties.The choices array can also contain a Separator.
 * @property {Function} validate - Receive the user input and answers hash.Should return true if the value is valid, and an error message(String) otherwise.If false is returned, a default error message is provided.
 * @property {Function} filter - Receive the user input and answers hash.Returns the filtered value to be used inside the program.The value returned will be added to the Answers hash.
 * @property {Function} transformer - Receive the user input, answers hash and option flags, and return a transformed value to display to the user.The transformation only impacts what is shown while editing.It does not modify the answers hash.
 * @property {(Function, Booleanm)} when - Receive the current user answers hash and should return true or false depending on whether or not this question should be asked.The value can also be a simple boolean.
 * @property {Number} pageSize - Change the number of lines that will be rendered when using list, rawList, expand or checkbox.
 * @property {String} prefix - Change the default prefix message.
 * @property {String} suffix - Change the default suffix message.
 * @property {Boolean} askAnswered - Force to prompt the question if the answer already exists.
 * @property {Boolean} loop - Enable list looping.Defaults: true
 */

/**
 * Type of the prompt input
 * @typedef {( "list" | "rawlist" | "expand" | "checkbox" | "confirm" | "input" | "number" | "password" | "editor" )} PromptTypes
 */