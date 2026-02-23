import { createApp, reactive } from "petite-vue";
import { ucr } from "./ucr.js";
import { utils } from "./utils.js";
import { sl } from "./shortlist.js";
import { hs } from "./hypersearch.js";
import { capModal } from "./cap-modal.js";
import { vehicleCardData } from "./vehicle-card-data.js";
import { cw } from "./cw.js";
import {repeater} from "./repeater.js";

export function createGlobalState() {
    window.store = reactive({
        sitename: "Bluesky",
        utils,
        ucr,
        cw,
        sl,
        hs,
        capModal,
        vehicleCardData,
        repeater
    });

    createApp({ store }).mount();
}
