import { baseProps } from "./base-props.js";

const bskVehicleCardActions = {
    ...baseProps,
    init(el) {
        this.vehicleCardDataGenerator(el);
    },
    dynamicButtonClasses() {
        const obj = {};
        const addClasses = (arg) => (obj[arg] = true);
        addClasses(
            this.is === "blank"
                ? "btn-blank text-underline py-0"
                : "btn-primary"
        );
        return obj;
    },
};

export { bskVehicleCardActions };
