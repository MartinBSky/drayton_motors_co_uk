import { baseProps } from "./base-props.js";

export const bskVehicleCardTitles = {
    ...baseProps,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
