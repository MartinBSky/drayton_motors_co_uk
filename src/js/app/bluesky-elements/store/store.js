import { createApp, reactive } from "petite-vue";
import { ucr } from "./ucr.js";
import { utils } from "./utils.js";
import { sl } from "./shortlist.js";
import { capModal } from "./cap-modal.js";
import { vehicleCardData } from "./vehicle-card-data.js";
import { cw } from "./cw.js";
import { ts } from "./ts.js";
import { tsl } from "./ts-lite.js";
import { tsm } from "./ts-makes.js";

export function createGlobalState() {
    window.store = reactive({
        sitename: "Bluesky",
        utils,
        ucr,
        cw,
        ts,
        tsl,
        tsm,
        sl,
        capModal,
        vehicleCardData,
    });

    createApp({ store }).mount();
}
