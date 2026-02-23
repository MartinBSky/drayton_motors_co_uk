/**
	* @name isValidUkRegPlate
	* @description Takes a string and checks if it's a valid Uk reg plate
	* @param {String} registration Reg plate to be checked
	* @returns {Boolean} isValid
*/
export function isValidUkRegPlate(registration) {
	const strippedRegistration = registration.replace(/\s/g, "");
	const regex = /(^[A-Za-z]{2}[0-9]{2}[A-Za-z]{3}$)|(^[A-Za-z][0-9]{1,3}[A-Za-z]{3}$)|(^[A-Za-z]{3}[0-9]{1,3}[A-Za-z]$)|(^[0-9]{1,4} [A-Za-z]{1,2}$)|(^[0-9]{1,3}[A-Za-z]{1,3}$)|(^[A-Za-z]{1,2}[0-9]{1,4}$)|(^[A-Za-z]{1,3}[0-9]{1,3}$)/
	return regex.test(strippedRegistration);
}

// Regex Adapted from : https://gist.github.com/danielrbradley/7567269