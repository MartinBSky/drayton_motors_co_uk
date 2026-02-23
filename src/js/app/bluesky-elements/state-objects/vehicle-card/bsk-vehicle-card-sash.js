import { baseProps } from "./base-props.js";

export const bskVehicleCardSash = {
    ...baseProps,
    text: null,
    sashType: 'light',
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
