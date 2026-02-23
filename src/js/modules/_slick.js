export function initSlick() {
  // Initialise slider
  $('.slider').slick({
    dots: true,
    infinite: true,
    speed: 500,
    fade: true,
    cssEase: 'linear',
    lazyLoad: 'ondemand',
    adaptiveHeight: true
  })

  $('.carousel > div').addClass('slick-carousel') // Add class to similar cars
  $('.carousel_aside > div').addClass('slick-carousel_aside') // Add class to carousels used as aside

  // Add class to similar cars
  $('.slick-carousel').slick({
    dots: true,
    speed: 300,
    infinite: false,
    slidesToShow: 1,
    slidesToScroll: 1,
    mobileFirst: true,
    lazyLoad: 'ondemand',
    responsive: [
      {
        breakpoint: 600,
        settings: {
          slidesToShow: 2,
          slidesToScroll: 2
        }
      },
      {
        breakpoint: 992,
        settings: {
          slidesToShow: 3,
          slidesToScroll: 3
        }
      },
      {
        breakpoint: 1024,
        settings: {
          slidesToShow: 5,
          slidesToScroll: 5,
          dots: true
        }
      }
    ]
  })

  $('.slick-carousel_aside').slick({
    dots: true,
    arrows: false,
    infinite: true,
    speed: 500,
    fade: true,
    cssEase: 'linear',
    lazyLoad: 'ondemand',
    adaptiveHeight: true
  })

  $(window).on("load", function () {
    // Bluesky Lightbox
    if ($("#blueskybox").length) {
      if ($.cookie("blueskybox") !== "true") {
        var blueskybox = $('#blueskybox').html()
        $.fancybox.open(blueskybox, {
          parent: "form:first",
          afterClose: function () {
            $.cookie("blueskybox", "true")
          }
        })
      }
    }
  })
}