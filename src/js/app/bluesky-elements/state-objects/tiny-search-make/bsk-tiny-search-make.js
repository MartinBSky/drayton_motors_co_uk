export const bskTinySearchMake = {

    mode: "standard",
    count: false,

    init(el) {
        store.tsm.staticQuery = this.staticQuery;
        store.tsm.webid = this.webid || store.tsm.webid;
        store.tsm.apiurl = this.apiurl || store.tsm.apiurl;
        store.tsm.searchPage = this.searchPage || store.tsm.searchPage;


        store.tsm.initializeMake();

    },

};

    