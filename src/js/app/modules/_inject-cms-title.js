(() => {
    const titleToInject = document.querySelector("#inject-title");
    if (!titleToInject) {
        return;
    }
    const titleToInjectDataAttr = document.querySelector("[data-inject-title]")
        .dataset.injectTitle;
    titleToInject.innerHTML = `<h1 class="display-1 mb-0 fw-bold">${titleToInjectDataAttr}</h1>`;
})();
