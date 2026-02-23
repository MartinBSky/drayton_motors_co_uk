// @name: isValidPostcode
// @description: Takes a string and checks if it's a valid postcode
// @params
//    postcode: String - Postcode to be checked
// @returns isValid: Boolean

export function isValidPostcode(postcode) {
  postcode = postcode.replace(/\s/g, "");
  const regex = /^[A-Z]{1,2}[0-9]{1,2} ?[0-9][A-Z]{2}$/i;

  return regex.test(postcode);
}