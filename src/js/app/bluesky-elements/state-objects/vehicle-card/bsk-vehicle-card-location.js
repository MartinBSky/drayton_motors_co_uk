import { baseProps } from "./base-props.js";

export const bskVehicleCardLocation = {
    ...baseProps,
    location: null,
    locationUrl: null,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
