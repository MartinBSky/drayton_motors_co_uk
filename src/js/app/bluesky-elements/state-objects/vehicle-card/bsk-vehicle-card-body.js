import { baseProps } from "./base-props.js";

export const bskVehicleCardBody = {
    ...baseProps,
    init(el) {
        this.vehicleCardDataGenerator(el);
        // window.onresize = () => checkBasedOnList();
    },
};
