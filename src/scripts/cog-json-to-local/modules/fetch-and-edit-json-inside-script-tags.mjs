import fetch from "node-fetch";
import jsdom from "jsdom";
const {
    JSDOM
} = jsdom;

async function fetchAndEditJsonInsideScriptTags(url, responseDataType = "list") {

    const req = await fetch(url, {
        method: "GET",
        mode: "no-cors"
    });
    const data = await req.text();
    const {
        document
    } = (new JSDOM(data)).window;

    const selector = `[bsk-data-response="${responseDataType}"]`;
    const repeaterContent = [...document.querySelectorAll(selector)]

    let returnData;

    if (responseDataType === "list") {

        returnData = repeaterContent.map(el => JSON.parse(el.textContent.trim()))

    } else if (responseDataType === "details") {

        returnData = JSON.parse(repeaterContent[0].textContent.trim())

    }

    return returnData;
}

export { fetchAndEditJsonInsideScriptTags };