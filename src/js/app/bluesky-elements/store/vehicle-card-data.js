export const vehicleCardData = {
    items: [],
    generate() {
        const vehicleDataScriptTags = [
            ...document.querySelectorAll(
                `bsk-vehicle-card script[id*="vehicleCardData"]`
            ),
        ];
        if (vehicleDataScriptTags.length === 0) return;
        this.items = vehicleDataScriptTags.map((script) => ({
            stockid: [script.id.replace("vehicleCardData_", "")],
            data: JSON.parse(script.textContent),
        }));
    },
};
