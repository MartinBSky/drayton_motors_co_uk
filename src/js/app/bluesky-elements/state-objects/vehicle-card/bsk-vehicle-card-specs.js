import { icon } from "@fortawesome/fontawesome-svg-core";
import { baseProps } from "./base-props.js";

export const bskVehicleCardSpecs = {
    ...baseProps,

    // props / data
    specs: null,
    specsList: null,
    icons: null,
    iconsList: null,
    formatMileage: true,

    init(el) {
        this.vehicleCardDataGenerator(el);
        this.specsList = (this.specs || "").split("|").filter(Boolean);
        this.iconsList = (this.icons || "").split("|").filter(Boolean);
    },

    specsCopyDynamicClasses() {
        const styleObjToReturn = {};
        const addClasses = (arg) => {
            if (arg) styleObjToReturn[arg] = true;
        };

        addClasses(
            (this.specs || "").split("|").filter(Boolean).length > 3
                ? "d-grid"
                : "d-flex flex-wrap"
        );

        addClasses(
            this.is === "default" && this.icons == false
                ? "border-1 border-top border-bottom"
                : ""
        );

        addClasses(
            this.is === "pills"
                ? "px-xl-1 px-xxl-2 justify-content-around"
                : "justify-content-between"
        );

        addClasses(this.is !== "bordered" ? "p-2" : "");
        addClasses(this.isListGrid() ? "list-view mx-auto" : "");

        return styleObjToReturn;
    },

    specDynamicClasses() {
        const styleObjToReturn = {};
        const addClasses = (arg) => {
            if (arg) styleObjToReturn[arg] = true;
        };

        if (this.is === "pills") {
            addClasses(
                "p-1 px-2 px-xl-1 px-xxl-2 bg-light rounded-pill border border-1"
            );
        }

        if (this.icons !== false) addClasses("has-icons");

        return styleObjToReturn;
    },

    // Formats "10000 mi" -> "10,000 mi" (only if formatMileage = true, and if no comma already)
    // Supports "10000mi" as well.
    formatSpecText(spec) {
        if (!spec) return spec;
        if (!this.formatMileage) return spec;

        const hasComma = /,/.test(spec);
        const hasMi = /\bmi\b/i.test(spec) || /\d+\s?mi\b/i.test(spec);

        if (hasComma || !hasMi) return spec;

        // add commas to the number directly before "mi"
        return spec.replace(/(\d+)(?=\s?mi\b)/i, (n) =>
            n.replace(/\B(?=(\d{3})+(?!\d))/g, ",")
        );
    },
};
