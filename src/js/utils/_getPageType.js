// @name: getPageType
// @description: returns the current page type
// @returns pageType: String
export function getPageType() {
  return dataLayer[1].pageType;
}