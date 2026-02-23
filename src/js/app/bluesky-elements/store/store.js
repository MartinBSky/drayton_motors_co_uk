import { createApp, reactive } from "petite-vue";
import { ucr } from "./ucr.js";
import { utils } from "./utils.js";
import { sl } from "./shortlist.js";
import { capModal } from "./cap-modal.js";
import { vehicleCardData } from "./vehicle-card-data.js";
import { cw } from "./cw.js";

export function createGlobalState() {
    window.store = reactive({
        sitename: "Bluesky",
        utils,
        ucr,
        cw,
        sl,
        capModal,
        vehicleCardData,
    });

    createApp({ store }).mount();
}
