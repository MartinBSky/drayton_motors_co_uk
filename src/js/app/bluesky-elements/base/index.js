import { createGlobalState } from "../store/store.js";
import { autoGenerateBskElements } from "./auto-generate-elements.js";

window.addEventListener("DOMContentLoaded", (event) => {
  if (!sessionStorage.getItem("bsk-is-init")) {
    createGlobalState();
    autoGenerateBskElements();
    store.sl.checkIfSession();
    sessionStorage.setItem("bsk-is-init", "true");
  }
});

window.onbeforeunload = function () {
  sessionStorage.removeItem("bsk-is-init");
};
