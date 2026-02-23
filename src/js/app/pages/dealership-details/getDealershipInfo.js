/**
 * @typedef IncFileReplacementMap
 * @type {object}
 * @property {RegExp} findRegex - Replacement string to find
 * @property {string} replacementString - String to be replaced
 */

/**
 * @typedef DealershipContactType
 * @type {object}
 * @property {String} phone
 */

/**
 * @typedef DealershipAddressType
 * @type {object}
 * @property {String} line1
 * @property {String} line2
 * @property {String} town
 * @property {String} postCode
 */

/**
 * @typedef DealershipLocationType
 * @type {object}
 * @property {String} lat
 * @property {String} long
 */

/**
 * @typedef DealershipType
 * @type {object}
 * @property {String} name
 * @property {DealershipContactType} contact
 * @property {DealershipAddressType} address
 * @property {DealershipLocationType} location
 */

/**
 * @name getDealership
 * @returns {DealershipType}
 */
export function getDealership() {
  return dealershipInfo
}
