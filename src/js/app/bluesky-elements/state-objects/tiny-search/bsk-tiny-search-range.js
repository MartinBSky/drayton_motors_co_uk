export const bskTinySearchRange = {

    dropDownTitle: 'Range',
    resetOptions: '',
    name: '',

    slider: false,
    singleSlider: false,
    step: 1,
    bubble: false,

    minValue: null,
    maxValue: null,

    startRange: 0,
    stopRange: 100,

    suffix: '',
    prefix: '',

    _pendingFilters: null,
    _isDragging: false,

    init(el) {

    },

    getMinFilter() {
        return store.ts.getFilter(`min${this.name}`);
    },

    getMaxFilter() {
        return store.ts.getFilter(`max${this.name}`);
    },

    /** Absolute min from the API filter values */
    absMin() {
        const filter = this.getMinFilter();
        if (!filter || !filter.values.length) return 0;
        return Number(filter.values[0].value);
    },

    /** Absolute max from the API filter values */
    absMax() {
        const filter = this.getMaxFilter();
        if (!filter || !filter.values.length) return 0;
        return Number(filter.values[filter.values.length - 1].value);
    },

    effectiveMin() {
        if (this._isDragging && this.minValue !== null) return Number(this.minValue);
        const filter = this.getMinFilter();
        if (!filter) return 0;
        if (filter.selectedValue !== -1) return Number(filter.selectedValue);
        return Number(filter.values[0]?.value ?? 0);
    },

    effectiveMax() {
        if (this._isDragging && this.maxValue !== null) return Number(this.maxValue);
        const filter = this.getMaxFilter();
        if (!filter) return 0;
        if (filter.selectedValue !== -1) return Number(filter.selectedValue);
        return Number(filter.values[filter.values.length - 1]?.value ?? 0);
    },

    /**
     * Calculate percentage position within the full range.
     * Uses absMin/absMax so both thumbs share the same scale.
     */
    rangePercent(value) {
        const min = this.absMin();
        const max = this.absMax();
        if (max === min) return 0;
        return Math.max(0, Math.min(100, ((Number(value) - min) / (max - min)) * 100));
    },

    clampedRangeValue(name, value) {
        value = Number(value);
        if (name.startsWith('min')) {
            const maxVal = this.effectiveMax();
            this.minValue = Math.min(value, maxVal);
        }
        if (name.startsWith('max')) {
            const minVal = this.effectiveMin();
            this.maxValue = Math.max(value, minVal);
        }
    },

    handleRangeInput(name, value) {
        this._isDragging = true;
        this.clampedRangeValue(name, value);
        this.debouncedRangeFilter(name, name.startsWith('min') ? this.minValue : this.maxValue);
    },

    debouncedRangeFilter: debounce(function(name, value) {
        if (!this._pendingFilters) {
            this._pendingFilters = {};
        }
        this._pendingFilters[name] = value;

        store.ts.busy = true;
        this.flushFilters();
    }, 500),

    async flushFilters() {
        if (!this._pendingFilters) return;

        const filters = { ...this._pendingFilters };
        this._pendingFilters = null;

        for (const [key, val] of Object.entries(filters)) {
            store.ts.combineQueryParams(key, val);
        }

        await store.ts.handleFilterRange();
        this._isDragging = false;
        this.minValue = null;
        this.maxValue = null;
    },
};

function debounce(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}
