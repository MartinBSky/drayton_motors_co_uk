export const bskTinySearchLite = {

    mode: "standard",

    init(el) {
        store.tsl.staticQuery = this.staticQuery;
        store.tsl.webid = this.webid || store.tsl.webid;
        store.tsl.apiurl = this.apiurl || store.tsl.apiurl;
        store.tsl.searchPage = this.searchPage || store.tsl.searchPage;
        store.tsl.textArray = this.textArray || store.tsl.textArray;
    },

};

    