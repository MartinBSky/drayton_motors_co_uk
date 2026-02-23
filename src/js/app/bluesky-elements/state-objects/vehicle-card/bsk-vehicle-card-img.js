import { baseProps } from "./base-props.js";

export const bskVehicleCardImg = {
    ...baseProps,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
