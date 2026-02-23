export const bskTextSearchFilter = {
  term: '',
  label: 'Search',
  targetSelector: null,
  filterableEls: null,
  matchTarget: null,
  init() {
    this.setFilterableEls();
    this.getSearchTermFromUrl();

    if (this.term !== '') {
      this.searchForMatch();
    }
  },
  setFilterableEls() {
    if (this.targetSelector) {
      this.filterableEls = document.querySelectorAll(this.targetSelector)
    }
  },
  searchForMatch() {
    let searchTerm = this.term.trim().toLocaleLowerCase();

    if (this.filterableEls) {
      const itemsToShow = Array.from(this.filterableEls).filter(el => {
        let searchableText = el.querySelector(this.matchTarget).innerText.toLocaleLowerCase();

        return searchableText.indexOf(searchTerm) > -1;
      })

      this.filterableEls.forEach(el => el.classList.add('visually-hidden'));
      itemsToShow.forEach(el => el.classList.remove('visually-hidden'))
    }
  },
  stopFormSubmit(event) {
    if (event.keyCode === 13 || event.key === 'Enter') {
      event.preventDefault();
    } 
  },
  getSearchTermFromUrl() {
    const urlParam = new URLSearchParams(window.location.search) ;
    const urlSearch = urlParam.get('search');

    if (urlSearch) {
      this.term = urlSearch
    }
  },  
  clearFilter() {
    this.term = '';
    window.history.pushState({}, "", window.location.pathname);
    this.searchForMatch();
  }
}