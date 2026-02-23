const errTitle = document.querySelector("#err-title");
if (errTitle) {
    const errTitleDataAttr =
        document.querySelector("[data-err-title]").dataset.errTitle;
    errTitle.innerHTML = `<h1 class="display-1 fw-bold">${errTitleDataAttr}</h1>`;
}
