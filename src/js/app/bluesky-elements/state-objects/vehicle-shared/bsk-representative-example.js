export const bskRepresentativeExample = {
  hasScroll: false,
  init(el) {
    this.checkForScroll(el);

    window.addEventListener('resized', () => this.checkForScroll(el));
  },
  checkForScroll(el) {
    const scrollContainer = el.querySelector(".scroll-container");

    if (!scrollContainer) return;
    
    this.hasScroll = scrollContainer.scrollWidth > scrollContainer.offsetWidth
  }
}