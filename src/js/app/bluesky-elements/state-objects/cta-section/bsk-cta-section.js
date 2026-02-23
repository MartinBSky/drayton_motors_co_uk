export const bskCtaSection = {
  title: null,
  bodyText: null,
  btnText: null,
  single: null,
  aspectRatio: null,
  imgSrc: null,
  valuationPage: "/valuation/multi-step-valuation/",
  redirectWithReg(e) {
    const registration = this.$refs.regInput.value;
    window.location.href = `${this.valuationPage}?Registration=${registration}`;
  },
};
