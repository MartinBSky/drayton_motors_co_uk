export const sl = {
    carsMounted: [],
    cars: [],
    isShortlistPage: false,
    get count() {
        return this.cars.length;
    },
    get sessionCars() {
        return window.sessionStorage.getItem("shortlist");
    },
    reveal: false,
    checkIfSession() {
        const jsonCars = JSON.parse(this.sessionCars);
        const conditions = jsonCars === null || jsonCars.length === 0;
        if (!conditions) {
            jsonCars.forEach((car) => this.cars.push(car));
        }
    },
    checkIfAdded: function (uniqueRef) {
        const carNamesArr = this.cars.map((car) => car.stockId);
        return carNamesArr.includes(uniqueRef);
    },
    rmFromList(car) {
        const filteredCars = this.cars.filter(
            (storedCar) => storedCar.stockId !== car.stockId
        );
        this.cars = filteredCars;
        this.sessionSetItems();
    },
    rmFromSummary(stockId, el) {
        const event = new CustomEvent("removingFromShortlistSummary", {
            bubbles: true,
            cancelable: true,
            detail: {
                stockId,
                el,
            },
        });
        el.dispatchEvent(event);
    },
    sessionSetItems() {
        window.sessionStorage.setItem("shortlist", JSON.stringify(this.cars));
    },
    activeConfirm : null,
    confirmationCheck(stateObj) {
        $('#shortlistModal').modal('show');
        this.activeConfirm = stateObj
    },
    removalConfirmation(bool) {
        const {stockId, outermostElement : el} = this.activeConfirm;
        if (bool === true) {
            this.rmFromSummary(stockId, el)
        }
        $('#shortlistModal').modal('hide');
        // $('#shortlistConfirm').modal('hide');
    },
    shortlistUsed : false,
    showShortlistFirstUseModal() {
        $('#shortlistModal').modal('show');
    },
};
