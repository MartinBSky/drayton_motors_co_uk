export const bskUiHeading = {
    title: null,
    size: null,
    baseFontSize: null,
    fontSizePx: null,
    fontSizeRem: null,
    lineHeightPx: null,
    lineHeightPercentage: null,
    marginBottomPx: null,
    marginBottomRem: null,
    init(el) {
        this.setTitle();
        this.extractBaseFontSize(el);
        this.extractFontSize(el);
        this.extractLineHeight(el);
        this.extractMarginBottom(el);
    },
    setTitle() {
        this.title = this.size.includes("display")
            ? this.size.replace("-", " ")
            : `heading ${this.size}`;
    },
    extractBaseFontSize(el) {
        const html = document.querySelector("html");
        this.baseFontSize = window
            .getComputedStyle(html)
            .getPropertyValue("font-size");
    },
    extractFontSize(el) {
        const heading = el.querySelector(".this-font");
        this.fontSizePx = window
            .getComputedStyle(heading)
            .getPropertyValue("font-size");
        this.fontSizeRem =
            this.fontSizePx.replace("px", "") /
            this.baseFontSize.replace("px", "");
    },
    extractLineHeight(el) {
        console.log("extractLineHeight()", el);
        const heading = el.querySelector(".this-font");
        this.lineHeightPx = window
            .getComputedStyle(heading)
            .getPropertyValue("line-height");
        this.lineHeightPercentage = Number.parseFloat(
            this.lineHeightPx.replace("px", "") /
                this.fontSizePx.replace("px", "")
        ).toFixed(1);
        console.log("lineHeightPercentage", this.lineHeightPercentage);
    },
    extractMarginBottom(el) {
        const heading = el.querySelector(".this-font");
        this.marginBottomPx = window
            .getComputedStyle(heading)
            .getPropertyValue("margin-bottom");
        console.log("marginBottomPx", this.marginBottomPx);
        this.marginBottomRem =
            this.marginBottomPx.replace("px", "") /
            this.baseFontSize.replace("px", "");
        console.log("marginBottomRem", this.marginBottomRem);
    },
};
