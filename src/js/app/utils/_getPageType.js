/**
 * @name: getPageType
 * @description: returns the current page type
 * @returns {String} pageType
 */
export function getPageType() {
  return dataLayer[1].pageType;
}