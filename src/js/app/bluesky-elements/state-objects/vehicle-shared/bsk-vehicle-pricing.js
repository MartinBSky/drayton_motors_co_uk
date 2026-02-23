export const bskVehiclePricing = {
    price: null,
    monthly: null,
    was: null,
    save: null,
    vat: null,
    init(el) {
        if (this.was) this.was = this.was.replace("~", "");
        if (this.price) this.price = this.price.replace("~", "");
        if (this.vat) this.vat = this.vat.replace("~", "");
        if (this.was && this.price && this.was > this.price) {
            this.save = (this.was.replace(",", "") - this.price.replace(",", "")).toLocaleString();
        }
        console.log(this.save);
    }
}