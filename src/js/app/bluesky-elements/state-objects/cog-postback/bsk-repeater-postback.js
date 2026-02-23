const bskRepeaterPostback = {
    btnText: null,
    btnActive: false,
    hardcodedquery: null,
    viewAllUrl: null,
    viewAllText: null,

    init() {

        if (this.btnActive) {

            this.loadRepeaterQuery()

        }

    },
    loadRepeaterQuery() {

        window.__doPostBack('btnHidden', this.hardcodedquery);

        store.repeater.updateStore(this);

    },
    isActive() {

        return store.repeater.activeViewUrl === this.viewAllUrl

    }

};
export { bskRepeaterPostback };
