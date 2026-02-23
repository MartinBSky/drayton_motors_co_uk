import { sharedSlickOptions } from "./shared-slick-options.js";
import { sharedThumbsOptions } from "./shared-slick-options.js";

export function standardInit(el, thumbsToShow) {
  const gallery = el.querySelector(".gallery:not(.gallery--fw)");
  const thumbs = el.querySelector(".gallery-thumbs:not(.gallery-thumbs--fw)");

  if (!gallery || !thumbs) return;

  $(gallery).slick({
    slide: ".img-slide",
    asNavFor: thumbs,
    lazyLoad: "ondemand",
    ...sharedSlickOptions,
  });

  // if more than 992px load thumbs
  if (window.innerWidth >= 992) {
    loadThumbs(thumbs, thumbsToShow, gallery);
  } else {
    window.addEventListener("resize orientationchange", () => {
      if (window.innerWidth >= 992) {
        loadThumbs(thumbs, thumbsToShow, gallery);
      }
    })
  }

  let resizeTimer;

  const refreshSlick = () => {

    if (!$(gallery).hasClass("slick-initialized")) return;


    $(gallery).slick("setPosition");


    $(gallery).slick("refresh");
  };

  $(window).on("resize orientationchange", () => {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(refreshSlick, 150);
  });


}


function loadThumbs(thumbs, thumbsToShow = 6, gallery) {
  $(thumbs).slick({
    rows: 0,
    slidesToShow: thumbsToShow,
    slidesToScroll: 1,
    asNavFor: gallery,
    centerMode: false,
    focusOnSelect: true,
    lazyLoad: "ondemand",
    ...sharedThumbsOptions,
  });

  window.removeEventListener("resize orientationchange", loadThumbs);
}