import { bskErr } from "../../shared/err-log.js";

const bskTabsToggle = {
    target: null,
    targetTabList: null,
    hideTargetTabs: false,
    tabOne: null,
    tabTwo: null,
    toggleOneLabel: null,
    toggleTwoLabel: null,
    activeToggle: 1,
    init(el) {
        this.linkToggleToTabs(el);
        this.setActiveToggle();
    },
    linkToggleToTabs(el) {
        this.targetTabList = document.querySelector(
            `${this.target} [role="tablist"]`
        );

        if (!this.targetTabList) {
            bskErr(`targetTabList not found`);
            return;
        }

        if ([...this.targetTabList.querySelectorAll("li")].length > 2) {
            bskErr(
                `bsk-toggle-tabs is not designed for use with more than 2 tabs`
            );
            return;
        }

        this.tabOne = this.targetTabList.querySelector(
            `li:nth-of-type(1) button`
        );
        this.tabTwo = this.targetTabList.querySelector(
            `li:nth-of-type(2) button`
        );
        if (this.hideTargetTabs) {
            this.targetTabList.style = "display:none!important;";
        }
    },
    setActiveToggle() {
        const tabsButtons = [
            ...this.targetTabList.querySelectorAll("li button"),
        ];
        const indexOfActiveTabButton = tabsButtons.findIndex((el) =>
            el.classList.contains("active")
        );
        if (indexOfActiveTabButton === -1) {
            bskErr("No active tab found");
            return;
        }
        this.$refs.switch.checked = indexOfActiveTabButton === 0 ? false : true;
        this.setActiveLabel();
    },
    setActiveLabel() {
        const tabsButtons = [
            ...this.targetTabList.querySelectorAll("li button"),
        ];
        const indexOfActiveTabButton = tabsButtons.findIndex((el) =>
            el.classList.contains("active")
        );
        this.activeToggle = indexOfActiveTabButton === 0 ? 1 : 2;
    },
    toggleTabs() {
        const tabToClick = this.$refs.switch.checked ? "tabTwo" : "tabOne";
        this[tabToClick].click();
        this.setActiveLabel();
    },
    toggleTabsViaLabel(el) {
        if (!el.classList.contains("active")) {
            this.$refs.switch.checked = !this.$refs.switch.checked;
            this.toggleTabs();
        }
    },
};

export { bskTabsToggle };
