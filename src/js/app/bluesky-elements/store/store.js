import { createApp, reactive } from "petite-vue";
import { sl } from "./shortlist.js";


export function createGlobalState() {
  window.store = reactive({
    sitename: "Bluesky",
    sl,
  });

  createApp({ store }).mount();
}
