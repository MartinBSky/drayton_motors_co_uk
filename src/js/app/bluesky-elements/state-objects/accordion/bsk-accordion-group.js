export const bskAccordionGroup = {
    flush: false,
    alwaysOpen: false,
    randAlphaNumeric: null,
    id: null,
    init(el) {
        this.randAlphaNumeric = Math.random()
            .toString(36)
            .replace(/[^a-z]+/g, "")
            .substr(0, 5);
        this.id = `accordionGroup_${this.randAlphaNumeric}`;
        const nestedAccordionItems = el.querySelectorAll(
            "bsk-accordion-item .accordion-collapse"
        );
        if (!this.alwaysOpen) {
            nestedAccordionItems.forEach(
                (item) => (item.dataset.bsParent = `#${this.id}`)
            );
        }
    },
};
