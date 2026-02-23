import { icon } from "@fortawesome/fontawesome-svg-core";
import { baseProps } from "./base-props.js";

export const bskVehicleCardSpecs = {
    ...baseProps,
    specs: null,
    specsList: null,
    icons: null,
    iconsList: null,
    position: 'center',
    init(el) {
        this.vehicleCardDataGenerator(el);
        this.specsList = this.specs.split("|");
        this.iconsList = this.icons.split("|");
    },
    specsCopyDynamicClasses() {
        const styleObjToReturn = {};
        const addClasses = (arg) => (styleObjToReturn[arg] = true);
        addClasses(
            this.specs.split("|").length > 3 ? "d-grid" : "d-flex flex-wrap"
        );
        addClasses(
            this.is === "default" && this.icons == false
                ? "border-1 border-top border-bottom"
                : ""
        );
        addClasses(
            this.is === "pills"
                ? "justify-content-center"
                : ""
        );
        addClasses(
            this.is === "line"
                ? "justify-content-start gap-3"
                : ""
        );
        addClasses(this.is !== "bordered" ? "py-2 " : "");
        addClasses(this.isListGrid() ? "list-view mx-auto" : "");
        return styleObjToReturn;
    },
    specDynamicClasses() {
        const styleObjToReturn = {};
        const addClasses = (arg) => (styleObjToReturn[arg] = true);
        if (this.is === "pills")
            addClasses(
                "p-1 px-2 px-xl-1 px-xxl-2 rounded-2 border border-1"
            );
        if (this.icons !== false) addClasses("has-icons");
        return styleObjToReturn;
    },
    formatSpecText(spec) {
        return !spec.includes(",")
            ? spec.replace(/(^.*)([0-9]{3})/, "$1,$2")
            : spec;
    },
};
