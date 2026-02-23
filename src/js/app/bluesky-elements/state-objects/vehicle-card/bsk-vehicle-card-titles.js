import { baseProps } from "./base-props.js";

export const bskVehicleCardTitles = {
    ...baseProps,
    position: 'center',
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
