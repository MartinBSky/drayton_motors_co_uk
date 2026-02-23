
import { watchAttributeUpdatesAndUpdateState } from "../../shared/watch-attribute-updates.js";
export const bskImageEngine = {
    capid: null,
    make: null,
    model: null,
    version: null,
    modelYear: null,
    powerTrain: null,
    transmission: null,
    bodySize: null,
    trim: null,
    width: "500",
    aspectRatio: "16:10",
    paintId: null,
    angle: "01",
    zoomtype: null, //"fullscreen",
    loading: true,
    classList: "",
    customer: "",
    vehicleType: "car",
    errorLog: false,
    watchAttributeUpdatesAndUpdateState,
    init: function(el) {
        this.watchAttributeUpdatesAndUpdateState(el);
        const imgUrl = 
        `https://cdn.imagin.studio/getImage?customer=${this.customer}&capVehicleType=${this.vehicleType}&capid=${this.capid}&make=${this.make}&modelFamily=${this.model}&modelRange=${this.model}&modelVariant=${this.version}&modelYear=${this.modelYear}&powerTrain=${this.powerTrain}&transmission=${this.transmission}&bodySize=${this.bodySize}&trim=${this.trim}&paintId=${this.paintId}&aspectRatio=${this.aspectRatio}&angle=${this.angle}&zoomtype=${this.zoomtype}`;

        if (this.errorLog) {
            this.readResponseHeader(el, imgUrl);
        }

        this.loading = false;
        
    },

    getImageHeaders: async function(url) {
        return new Promise(async (resolve, reject) => {
            try {
                let request = new XMLHttpRequest();
                request.open("GET", url);
                request.onload = function () {
                    const headers = {};
                    request.getAllResponseHeaders()
                        .trim()
                        .split(/[\r\n]+/)
                        .map(value => value.split(/: /))
                        .forEach(keyValue => {
                            if (keyValue[0] !== '') headers[keyValue[0]] = keyValue[1];
                        });
                    resolve(headers)
                }
                request.onerror = function () { resolve({}) };
                request.responseType = "json";
                request.send();
            } catch (e) {
                console.error(e);
                resolve({});
            }
        });
    },

    readResponseHeader: async function(el, imgUrl) {
        let headers = await this.getImageHeaders(imgUrl);

        if (headers.hasOwnProperty('status') && headers['status'] === '500') {
            console.error("request was not satisfied: " + imgUrl);
            return;
        }

        if (headers.hasOwnProperty('x-imaginstudio-performed-matches')) {
            console.log("parameters and values that were substituted while near matching: " + JSON.stringify(headers['x-imaginstudio-performed-matches'], null, 2));
            return;
        }
        if (headers.hasOwnProperty('x-imaginstudio-request-resolved')) {
            console.log("request was succesfully near matched: " + imgUrl);
            return;
        }
        if (headers.hasOwnProperty('x-imaginstudio-request-found')) {
            console.log("request was entirely satisfied: " + imgUrl);
            return;
        }

        
        return;
    },


}