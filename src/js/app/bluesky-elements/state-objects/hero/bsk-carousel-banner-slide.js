export const bskCarouselBannerSlide = {
  buttonText: null,
  linkUrl: null,
  headline: null,
  synopsis: null,
  overlay: true,
  imgSrc: null,
  imgSrcSmall: null,
  imgSrcLarge: null,
  youtubeId: null,
  videoIsInit: false,
  initVideo() {

    if (this.youtubeId && !store.utils.currentBreakPoint.match(/xs|sm/)) {
      if (this.videoIsInit) return;
      this.videoIsInit = true;
      window.ytInitMain();
    }
  },
  init(el) {
    this.initVideo();
    document.addEventListener("breakPointChange", (e) => this.initVideo());
  },
};
