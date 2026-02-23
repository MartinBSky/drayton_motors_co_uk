export const bskPaginationHelper = {
    init(el) {
        console.log("bskPaginationStyler init", el);
    },
    handlePaginationClick(e, el) {
        const paginationLink = e.target.href;

        if (!paginationLink) {
            return;
        }

        let url = new URL(paginationLink);
        let { pathname: linkingPath } = url;
        const x = linkingPath
            .split("/")
            .filter((p) => p.trim() !== "" && !/news|offers/.test(p.trim()))[0];
        const path = window.location.pathname;
        window.location.href = `${path}${x}/`;
    },
};
