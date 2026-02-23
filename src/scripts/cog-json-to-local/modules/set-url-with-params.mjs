function setUrlWithParams({
    apiObj,
    paramValue = null
} = {}) {

    if (apiObj.param.required === true && !paramValue) {
        console.error("This api call requires a parameter value:", apiObj.param.key);
        return;
    }

    const base = 'http://localhost:7842'
    const url = new URL(`${base}${apiObj.url}`);

    if (paramValue) {
        url.searchParams.set(apiObj.param.key, paramValue);
    }

    return url;
}

export { setUrlWithParams };