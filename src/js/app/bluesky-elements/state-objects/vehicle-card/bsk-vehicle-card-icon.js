import { baseProps } from "./base-props.js";

export const bskVehicleCardIcon = {
    ...baseProps,
    target: null,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
