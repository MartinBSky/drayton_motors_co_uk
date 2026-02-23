const bskRepeaterTabButton = {
    btnText: null,
    btnActive: false,
    hardcodedquery: null,
    viewAllUrl: null,
    viewAllText: null,
    init(el) {

        if (this.btnActive) {
            window.__doPostBack('btnHidden', this.hardcodedquery);
            store.repeater.updateViewAll(this);
        }

    },
    loadRepeaterQuery(el) {
        
        window.__doPostBack('btnHidden', this.hardcodedquery);
        store.repeater.updateButtonState(this);
        store.repeater.updateViewAll(this);

    },
};
export { bskRepeaterTabButton };
