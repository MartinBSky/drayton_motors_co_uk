import { standardInit } from "./standard-init.js";
import { fullWidthInit } from "./full-width-init.js";

export const bskGallery = {
  thumbs : true,
  thumbsToShow: 4,
  imgCount : 0,
  galleryClick(el) {
    $(".gallery--fw").slick("slickGoTo", el.dataset.imgIndex);
  },
  init(el) {
    this.imgCount = this.images.split(',').length
    if (this.is === "full-width") {
      fullWidthInit(el);
    } else {
      standardInit(el, this.thumbsToShow);
    }
  },
};
