import { getUnorderedRegex } from '../../../utils'

// @name: getPageType
// @description: Sets up quick search on the find-us-page
// @returns :Void
export function initQuickSearch() {
  // Fuzzy Search
  const rows = $('.find-us__location')

  document.getElementById('find-us-search__quick-search-input')
    .addEventListener('keyup', (evt) => filterRows(evt.target.value, rows))
}

// @name: filterRows
// @description: Filters out rows by their contained text
// @params:
//    searchTerm: String - search string
//    rows: JQuery<HTMLElement> - All rows to be filtereds
// @returns filteredRows :HTMLElement
function filterRows(searchTerm, rows) {
  const searchRegex = getUnorderedRegex(searchTerm)

  let newRows

  return rows
    .show()
    .filter(function () {
      newRows = $(this)
        .text()
        .replace(/\s+/g, ' ')
      return !searchRegex.test(newRows)
    })
    .hide()
}