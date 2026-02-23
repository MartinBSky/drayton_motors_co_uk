export const bskLabels = {
    labels: [],
    allSpecs: [],
    labelsObj: {},
    labelCap: 5,
    expanded: false,

    init(el) {
        const parsed = this.tryJsonParse(this.labels);
        if (parsed && Array.isArray(parsed)) {
            this.allSpecs = parsed;
            this.buildLabelsObj();
        }
    },

    buildLabelsObj() {
        this.labelsObj = {};
        const list = this.expanded
            ? this.allSpecs
            : this.allSpecs.slice(0, this.labelCap);

        list.forEach((item) => {
            this.labelsObj[item.Name] = item.TopPriority.toString();
        });
    },

    toggleExpand() {
        this.expanded = !this.expanded;
        this.buildLabelsObj();
    },

    tryJsonParse(label) {
        try {
            return typeof label === 'string' ? JSON.parse(label) : label;
        } catch (e) {
            console.warn(`bskSpecsTable: JSON.parse(this.labels) failed!`);
            return [];
        }
    }
};
