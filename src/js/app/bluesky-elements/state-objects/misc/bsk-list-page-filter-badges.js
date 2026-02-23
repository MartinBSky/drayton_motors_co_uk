import { nextTick } from "petite-vue";
import { fetchAndUpdateDom } from "./bsk-list-page-filters.js";

const bskListPageFilterBadges = {
    filters: null,
    filtersArr: null,
    tagsToExclude: null,
    tagsToExcludeArr: null,
    franchise: null,
    init(el) {
        //
        if (this.tagsToExclude) {
            this.setTagsToExcludeArr();
        }
        this.setFiltersArr();
    },
    setBadgeBgColourBasedOnActiveState(passedFilter) {
        const queryStringParams = new URLSearchParams(window.location.search);
        const filter = queryStringParams.get("filter");
        return passedFilter === filter ? "bg-primary" : "bg-dark";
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
    returnKebabCaseValue(option) {
        return option.toLowerCase().trim().replace(/\s/g, "-");
    },
    filterCardsByBadgeOption(filter) {
        this.fetchFilteredCardsByBadge(filter);
    },
    async fetchFilteredCardsByBadge(filter) {
        const currentParams = new URLSearchParams(window.location.search);

        if (filter === "all") {
            currentParams.delete("filter");
            currentParams.delete("brand");
        } else {
            currentParams.set("filter", filter);
        }

        const paramsStr = currentParams.toString()
            ? `?${currentParams.toString()}`
            : "";

        await this.fetchAndUpdateDom(`${window.location.pathname}${paramsStr}`);
    },
    fetchAndUpdateDom,
};

export { bskListPageFilterBadges };
