import { baseProps } from "./base-props.js";

export const bskVehicleCardImgCount = {
    ...baseProps,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
};
