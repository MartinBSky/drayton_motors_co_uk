export const bskShortlistLocalHeart = {
  childClass: null,
  stockID: null,
  url: null,
  manufacturer: null,
  model: null,
  reg: null,
  year: null,
  price: null,
  image: null,
  colour: null,
  transmission: null,
  fuelType: null,
  mileage: null,
  addedToList: false,
  init(el) {
    const tempObj = JSON.parse(this.data.replace(/'/g, '"'));
    for (const key in tempObj) {
      this[key] = tempObj[key];
    }

    this.addToMountedArrAndSet();
  },

  // carsMounted
  addToMountedArrAndSet() {
    store.sl.carsMounted.push(this);
    if (store.sl.checkIfAdded(this.url)) {
      this.setAsAddedToList(this, true);
    }
  },
  //
  toggleShortlist() {
    if (this.addedToList === false) {
      if (!store.sl.checkIfAdded(this.url)) {
        this.addToStoreAndSession();
      } else {
        this.setAsAddedToList(this, true);
      }
    } else {
      this.rmFromStoreAndSession();
    }
  },
  //
  addToStoreAndSession() {
    this.setAsAddedToList(this, true);
    store.sl.cars.push(this);
    this.sessionSetItem();
  },
  //
  rmFromStoreAndSession() {
    this.setAsAddedToList(this, false);
    store.sl.cars.splice(store.sl.cars.indexOf(this), 1);
    this.sessionSetItem();
  },
  //
  setAsAddedToList(carObj, bool) {
    store.sl.carsMounted.forEach((car) => {
      if (car.url === carObj.url) car.addedToList = bool;
    });
  },
  //
  sessionSetItem() {
    window.sessionStorage.setItem("shortlist", JSON.stringify(store.sl.cars));
  },
};
