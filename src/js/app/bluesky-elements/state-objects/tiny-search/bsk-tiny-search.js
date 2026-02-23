export const bskTinySearch = {

    toggleClass: '',

    init(el) {
        store.ts.staticQuery = this.staticQuery;
        store.ts.webid = this.webid || store.ts.webid;
        store.ts.apiurl = this.apiurl || store.ts.apiurl;
        store.ts.searchPage = this.searchPage || store.ts.searchPage;
        store.ts.textArray = this.textArray || store.ts.textArray;
        
        if (localStorage.getItem('hypersearch-postcode')) {
            store.ts.postCode = localStorage.getItem('hypersearch-postcode');
        }

        store.ts.initialize();
    },

};

    