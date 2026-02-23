export const bskCtaSectionFullWidth = {
  title: null,
  bodyText: null,
  btnText: null,
  single: null,
  aspectRatio: null,
  imgSrc: null,
  valuationPage: "/valuation/multi-step-valuation/",
  redirectWithReg(e) {
    const registration = this.$refs.regInputFullWidth.value;
    window.location.href = `${this.valuationPage}?Registration=${registration}`;
  },
};
