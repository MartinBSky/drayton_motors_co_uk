export const bskAutotraderPriceIndicator = {
    rating: "", // HIGH, FAIR, GOOD, GREAT, LOW, NO ANALYSIS
    theme: "offcanvas", // offcanvas or modal
    size: "single", // single or stacked

    init(el) {
        // convert rating to lowercase for easier handling
        this.rating = this.toLowerCase(this.rating);
    },

    toLowerCase(str) {
        return str.toLowerCase();
    }

};
