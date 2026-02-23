import { baseProps } from "./base-props.js";

export const bskVehicleCard = {
    ...baseProps,
    checkBasedOnList() {
        const isSmallerScreenAndList =
            store.utils.currentBreakPoint.match(/xs|sm/) &&
            store.ucr.gridType === "list";
        if (isSmallerScreenAndList) store.ucr.toggleGridType();
    },
    init(el) {
        this.vehicleCardDataGenerator(el);
        window.onresize = () => this.checkBasedOnList();
    },
};
