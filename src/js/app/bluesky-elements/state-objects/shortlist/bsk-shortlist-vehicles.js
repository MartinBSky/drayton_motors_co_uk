export const bskShortlistVehicles = {
  rmDelayTime: 500,
  hideThenRemoveFromList(el, car) {
    const elToFadeOut = document.querySelector(`#car_${car.stockId}`);
    elToFadeOut.classList.add("opacity-0");
    setTimeout(() => store.sl.rmFromList(car), this.rmDelayTime);
    setTimeout(
      () => elToFadeOut.classList.remove("opacity-0"),
      this.rmDelayTime
    );
  },
};
