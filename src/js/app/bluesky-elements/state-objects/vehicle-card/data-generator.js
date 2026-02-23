function vehicleCardDataGenerator(el) {
    const idForQuery = el.closest("bsk-vehicle-card").id.replace("car_", "");
    const dataObjectToLoadOnComponent = store.vehicleCardData.items.find(
        (item) => item.stockid == idForQuery
    );
    if (!dataObjectToLoadOnComponent) return;
    Object.keys(dataObjectToLoadOnComponent.data).forEach(
        (key) => (this[key] = dataObjectToLoadOnComponent.data[key])
    );
}

export { vehicleCardDataGenerator };
