export const bskBreadcrumb = {
    divider: "/",
    itemOne: null,
    itemTwo: null,
    itemThree: null,
    itemFour: null,
    itemFive: null,
    items: [],
    bgColor: "bg-white",
    containerClass: "container-xxl",
    // methods
    init(el) {
        this.items = [];
        this.pushAsObj();
    },
    pushAsObj(itemNumber) {
        const propsToUpdate = Object.keys(this).filter((key) =>
            /^item[^s]/.test(key)
        );
        const returnObj = (prop) => ({
            text: this[prop].split(",")[0],
            url: this[prop].split(",")[1],
        });
        propsToUpdate.forEach((prop) => this.items.push(returnObj(prop)));
    },
    isLastItem(el, index) {
        if (index + 1 == this.items.length) {
            el.removeAttribute("href");
            return "page";
        }
    },
};
