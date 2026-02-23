import { baseProps } from "./base-props.js";

export const bskVehicleCardPricing = {
    ...baseProps,
    was: null,
    now: null,
    save: null,
    position: 'center',
    // updateListGridState() {
    //   this.isListGrid = store.ucr.gridType === 'list'
    // },
    defaultPTagListViewStyles() {
        const state = this.isListGrid();
        return {
            "list-view": state,
            "mx-auto": state,
            "gap-3": state,
            "fs-5": state,
        };
    },
    wasNowSavePTagListViewStyles() {
        const state = this.isListGrid();
        return {
            "list-view": state,
            "mx-auto": state,
            "gap-1": state,
            "fs-3": state,
        };
    },
    formatThousands(price) {
        if (price !== null && !price.includes(",")) {
            return price.replace(/([0-9]{3})$/, ",$1");
        } else {
            return price;
        }
    },
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
