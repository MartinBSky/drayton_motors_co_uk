import { fetchAndEditJsonInsideScriptTags } from './fetch-and-edit-json-inside-script-tags.mjs';
import { setUrlWithParams } from './set-url-with-params.mjs';

async function fetchAndReturnData({
    apiObj,
    paramValue = null
} = {}) {
    const url = setUrlWithParams({
        apiObj,
        paramValue
    })
    return await fetchAndEditJsonInsideScriptTags(url, apiObj.tagType)
}

export { fetchAndReturnData };

