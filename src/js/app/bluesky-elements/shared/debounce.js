export function debounce(obj, timeoutLength = 100) {
    let timeoutFunc;
    window.addEventListener("resize", () => {
        clearTimeout(timeoutFunc);
        timeoutFunc = setTimeout(() => obj.fn(), timeoutLength);
    });
}

export function debounceSearch(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}
