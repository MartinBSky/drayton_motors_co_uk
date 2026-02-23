import { nextTick } from "petite-vue";

const bskListPageFilters = {
    labelText: "Browse by category:",
    selectedOption: null,
    filters: null,
    filtersArr: null,
    tagsToExclude: null,
    tagsToExcludeArr: null,
    franchise: null,
    franchiseFilters: null,
    franchiseFiltersArr: null,
    isAside: false,
    ajaxTarget: null,
    init(el) {
        //
        if (this.is == "aside") {
            this.isAside = true;
        }
        if (this.tagsToExclude) {
            this.setTagsToExcludeArr();
        }
        if (this.franchiseFilters) {
            this.setFranchiseFiltersArr();
        }
        this.setFiltersArr();
        this.setSelectOptionOnLoad(el);
    },
    setFranchiseFiltersArr() {
        this.franchiseFiltersArr = this.franchiseFilters
            .split(",")
            .filter((filter) => filter.trim() !== "")
            .map((filter) => filter.trim());
    },
    setFiltersArr() {
        this.filtersArr = [
            ...new Set(
                this.filters
                    .split(",")
                    .filter((filter) => filter.trim() !== "")
                    .map((filter) => filter.trim())
            ),
        ];

        if (this.franchiseFilters) {
            this.filtersArr = this.filtersArr.filter(
                (f) => !this.franchiseFiltersArr.includes(f)
            );
        }

        if (this.tagsToExclude) {
            this.filtersArr = this.filtersArr.filter(
                (filter) => !this.tagsToExcludeArr.includes(filter.trim())
            );
        }
    },
    setTagsToExcludeArr() {
        this.tagsToExcludeArr = this.tagsToExclude
            .split(",")
            .filter((tag) => tag.trim() !== "")
            .map((tag) => tag.trim());
    },
    setSelectOptionOnLoad(el) {
        const queryStringParams = new URLSearchParams(window.location.search);
        const filter = queryStringParams.get("filter");
        const brand = queryStringParams.get("brand");

        const self = this;
        if (filter && filter !== "all") {
            nextTick(() => {
                self.$refs.select.options.namedItem(
                    this.returnKebabCaseValue(filter)
                ).selected = true;
            });
        }

        if (brand && brand !== "all") {
            nextTick(() => {
                self.$refs.franchiseSelect.options.namedItem(
                    this.returnKebabCaseValue(brand)
                ).selected = true;
            });
        }
    },
    returnKebabCaseValue(option) {
        return option.toLowerCase().trim().replace(/\s/g, "-");
    },
    filterCardsByOption(el) {
        const filter = el.value.toLowerCase().trim().replace(/\s/g, "-");
        this.fetchFilteredCards(filter);
    },
    async fetchFilteredCardsByBrand(el) {
        const currentParams = new URLSearchParams(window.location.search);
        currentParams.delete("brand");

        if (this.$refs.franchiseSelect.value !== "all") {
            currentParams.set("brand", this.$refs.franchiseSelect.value);
        }

        const paramsStr = currentParams.toString()
            ? `?${currentParams.toString()}`
            : "";

        await this.fetchAndUpdateDom(`${window.location.pathname}${paramsStr}`);
    },
    async fetchFilteredCards(filter) {
        const currentParams = new URLSearchParams(window.location.search);
        currentParams.delete("filter");
        if (this.$refs.select.value !== "all") {
            currentParams.set("filter", this.$refs.select.value);
        }

        const paramsStr = currentParams.toString()
            ? `?${currentParams.toString()}`
            : "";

        await this.fetchAndUpdateDom(`${window.location.pathname}${paramsStr}`);
    },
    async fetchAndUpdateDom(urlStr) {
        const response = await fetch(urlStr);
        const data = await response.text();
        const parser = new DOMParser();
        const tempDoc = parser.parseFromString(data, "text/html");
        const targetSelector = this.ajaxTarget ? `${this.ajaxTarget}` : "main";
        const tempDocTarget = tempDoc.querySelector(targetSelector);
        const domTarget = document.querySelector(targetSelector);
        domTarget.replaceWith(tempDocTarget);
        window.history.pushState({}, "", urlStr);
    },
};

const { fetchAndUpdateDom } = bskListPageFilters;

export { bskListPageFilters, fetchAndUpdateDom };
