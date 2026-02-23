import { sharedCtaLogic } from "./shared-logic.js";

const bskCtaSection = {
    brand:null,
    redirectWithRegAndMileage() {
        const registration = this.$refs.regInput.value;
        const mileage = this.$refs.mileage.value;
        let redirectLink = `${this.serviceBookingPage}?regNumber=${registration}&mileage=${mileage}`;
        window.location.href = redirectLink;
    },

    redirectWithReg() {
        const registration = this.$refs.regInput.value;
        window.location.href = `${this.valuationPage}?Registration=${registration}`;
    },

    redirectWithPostcode() {
        const brandPath = (this.brand) ? `/${this.brand}` : ''
        const postcode = this.$refs.postcodeinput.value;
        window.location.href = `${brandPath}/find-us?COGPostCode=${postcode}`
    }

};

Object.assign(bskCtaSection, sharedCtaLogic);

export { bskCtaSection };
