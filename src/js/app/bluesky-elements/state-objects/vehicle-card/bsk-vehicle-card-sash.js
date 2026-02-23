import { baseProps } from "./base-props.js";

export const bskVehicleCardSash = {
    ...baseProps,
    text: null,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
