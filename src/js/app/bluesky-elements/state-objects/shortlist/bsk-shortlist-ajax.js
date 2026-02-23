export const bskShortlistAjax = {
    rowCols: "row-cols-1 row-cols-md-2 row-cols-lg-4",
    rmDelayTime: 500,
    usedListUrl: '/inc/modules/used-list/ajax.aspx',
    _currentList: null,
    _hasItems : false,
    get hasItems() {
        return this._hasItems;
    },
    set hasItems(arg) {
        this._hasItems = arg;
    },
    get currentList() {
        return this._currentList;
    },
    set currentList(arg) {
        this._currentList = arg;
    },
    listenAndTrigger(el) {
        document.addEventListener("removedFromShortlist", (e) => {
            this.hideThenRemoveFromList(el, e.detail.stockId);
        });
        document.addEventListener("addedToShortlist", (e) => {
            this.withItems([`cogstock_id=${e.detail.stockId}`], el, true);
        });
    },
    hideThenRemoveFromList(el, stockId) {
        const elToFadeOut = document.querySelector(`[bsk-shortlist-id*="car_${stockId}"]`);
        elToFadeOut.classList.add("opacity-0");
        setTimeout(() => {
            elToFadeOut.remove()
        }, this.rmDelayTime);
    },
    async getUsedCarsForShortlist(el) {
        const stockIds = store.sl.cars.map((item) => `cogstock_id=${item.stockId}`);
        if (stockIds.length === 0) {
            this.noItems(el);
        } else {
            this.withItems(stockIds, el);
        }
        return;
    },
    noItems(el) {
        this.hasItems = false;
        this.currentList = this.$refs.list;
        this.currentList.insertAdjacentHTML(
            "afterbegin",
            /*html*/ `
            <h2 class="display-5 py-5 text-center">Sorry, no shortlist items found</h2>
            `
        );
        this.setAndDispatchEvent(el);
        this.listenAndTrigger(el);
    },
    async withItems(stockIds, el, once = false) {
        this.currentList = this.$refs.list;
        let queryStringJoin = stockIds.join("&");
        const response = await fetch(
            `${this.usedListUrl}?no_head=true&${queryStringJoin}`
        );
        const data = await response.text();
        this.setAndDispatchEvent(el);
        const parser = new DOMParser();
        const doc = parser.parseFromString(data, "text/html");
        const usedListItems = doc.querySelectorAll(
            `div[id*="RepeaterUpdatePanel"] [bsk-shortlist-id*="car_"]`
        );

        if (this.hasItems === false) {
            this.currentList.innerHTML = "";
            this.hasItems = true;
        }

        usedListItems.forEach((item) =>
        this.currentList.insertAdjacentHTML("afterbegin", item.outerHTML)
        );

        if (once === false) {
            this.listenAndTrigger(el);
        }
    },
    setAndDispatchEvent(el) {
        const event = new Event("shortlistLoaded", {
            bubbles: true,
            cancelable: true,
        });
        el.dispatchEvent(event);
    },
    mounted(el) {
        store.sl.isShortlistPage = true;
        setTimeout(() => this.getUsedCarsForShortlist(el), 0);
    },
    $template: /*html*/ `
    <div>
        <style>
            bsk-shortlist-ajax [bsk-shortlist-id*="car_"] {
                opacity: 1;
                transition : opacity var(--rm-delay-time) ease-in-out;
            }
        </style>
        <div class="row no-gutters" :class="rowCols" id="used-list" ref="list" :style="{ '--rm-delay-time' : rmDelayTime + 'ms' }"></div>
    </div>
    `,
};
