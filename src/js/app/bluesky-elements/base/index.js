import { createGlobalState } from "../store/store.js";
import { autoGenerateBskElements } from "./auto-generate-elements.js";

window.addEventListener("DOMContentLoaded", (event) => {
    createGlobalState();
    store.vehicleCardData.generate();
    autoGenerateBskElements();
    store.utils.setUtilsBreakPoint();
    store.sl.checkIfSession();
});

window.addEventListener("resize", () => store.utils.setUtilsBreakPoint());
(() => {
    
    const prm = Sys.WebForms.PageRequestManager.getInstance();
    prm.add_pageLoaded(() => { store.vehicleCardData.generate();  });
        
})();