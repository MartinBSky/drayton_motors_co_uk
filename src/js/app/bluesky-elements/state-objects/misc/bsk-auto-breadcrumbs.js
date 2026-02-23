export const bskAutoBreadcrumbs = {
    /*

    breadcrumbNameEditor : START

    This is probably the method you'll most often need to edit.
    It allows you to override the default breadcrumb link names.
    Use it to override with correct brand name case etc.

    */
    breadcrumbNameEditor(str) {
        // Add in whatever you need to override on the default link names
        return str
            .replace(/-/g, " ")
            .replace(/\.(htm[l]?|asp[x]?|php|jsp)$/, "")
            .replace("Bmw", "BMW")
            .replace("Peugeot", "PEUGEOT")
            .replace("Mini", "MINI")
            .replace("Skoda", "SKODA");
    },
    /*

    breadcrumbNameEditor: END

    */
    pathAsArrOfStrings: null,
    breadcrumbItems: [
        {
            name: "Home",
            link: "/",
        },
    ],
    init(el) {
        this.createPathAsArrOfStrings();
        this.populateBreadcrumbItemsArr();
    },

    breadcrumbLinkEdited(str) {
        return `/${this.pathAsArrOfStrings
            .slice(0, this.pathAsArrOfStrings.indexOf(str) + 1)
            .join("/")}`;
    },
    populateBreadcrumbItemsArr() {
        this.breadcrumbItems = this.breadcrumbItems.concat(
            this.pathAsArrOfStrings.map(this.breadcrumbItemCreator)
        );
    },

    breadcrumbItemCreator(item) {
        if (item !== "pages") {
            return {
                name: this.breadcrumbNameEditor(item),
                link:
                    "/" +
                    this.pathAsArrOfStrings
                        .slice(0, this.pathAsArrOfStrings.indexOf(item) + 1)
                        .join("/"),
            };
        }
    },
    createPathAsArrOfStrings() {
        let arr = window.location.pathname
            .substring(1)
            .replace(/\?.*$/, "")
            .split("/")
            .filter((x) => x.trim() !== "");

        if (arr.some((item) => /locations/.test(item))) {
            this.editArrWhenOnDealerDetailsPage(arr);
        }

        if (
            arr.some((item) => /used-|new-/.test(item) && /-details/.test(item))
        ) {
            this.editArrWhenOnUsedVehicleDetailsPage(arr);
        }

        this.pathAsArrOfStrings = arr;
    },
    editArrWhenOnUsedVehicleDetailsPage(arr) {
        arr.splice(
            arr.indexOf("used-car-details") + 1,
            arr.length - arr.indexOf("used-car-details")
        );
    },
    editArrWhenOnDealerDetailsPage(arr) {
        arr.splice(
            arr.indexOf("locations"),
            arr.length - arr.indexOf("locations"),
            "find-us"
        );
    },
    isNotFirstOrLastItem(index) {
        return index !== this.breadcrumbItems.length - 1;
    },
};
