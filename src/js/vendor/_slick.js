// Initialise slider
// $('.slider').slick({
//   dots: true,
//   infinite: true,
//   speed: 500,
//   fade: true,
//   cssEase: 'linear',
//   lazyLoad: 'ondemand',
//   adaptiveHeight: true,
//   nextArrow: '<button class="carousel-control-next" type="button"><span class="carousel-control-next-icon" aria-hidden="true"></span><span class="visually-hidden">Next</span></button>',
//   prevArrow: '<button class="carousel-control-prev" type="button"><span class="carousel-control-prev-icon" aria-hidden="true"></span><span class="visually-hidden">Previous</span></button>',
// })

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
  dots: true,
  nextArrow: '<button class="carousel-control-next" type="button"><span class="carousel-control-next-icon" aria-hidden="true"></span><span class="visually-hidden">Next</span></button>',
  prevArrow: '<button class="carousel-control-prev" type="button"><span class="carousel-control-prev-icon" aria-hidden="true"></span><span class="visually-hidden">Previous</span></button>',
  responsive: [
    {
      breakpoint: 768,
      settings: {
        slidesToShow: 2,
        slidesToScroll: 2
      }
    },
    {
      breakpoint:1080,
      settings: {
        slidesToShow: 3,
        slidesToScroll: 3,
        arrows: true
      }
    },
    {
      breakpoint: 1450,
      settings: {
        slidesToShow: 4,
        slidesToScroll: 4,
        arrows: true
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
  adaptiveHeight: true,
})

$('.image-gallery__ul').slick({
  dots: true,
  speed: 300,
  infinite: false,
  slidesToShow: 1,
  slidesToScroll: 1,
  mobileFirst: true,
  lazyLoad: 'ondemand',
  dots: true,
  responsive: [
    {
      breakpoint: 650,
      settings: {
        slidesToShow: 2,
      }
    },
    {
      breakpoint:1080,
      settings: {
        slidesToShow: 3,
      }
    },
    {
      breakpoint: 1450,
      settings: {
        slidesToShow: 4,
      }
    }
  ]
})


$('.news-featured-slider').slick({
  dots: true,
  infinite: true,
  speed: 500,
  cssEase: 'linear',
  lazyLoad: 'ondemand',
  adaptiveHeight: true,
  autoplay: true,
  autoplaySpeed: 12000,
  autoplayHoverPause: true,
  nextArrow: '<button class="carousel-control-next" type="button"><span class="carousel-control-next-icon" aria-hidden="true"></span><span class="visually-hidden">Next</span></button>',
  prevArrow: '<button class="carousel-control-prev" type="button"><span class="carousel-control-prev-icon" aria-hidden="true"></span><span class="visually-hidden">Previous</span></button>',
})

$('.related-articles-carousel').slick({
  dots: true,
  infinite: true,
  speed: 500,
  cssEase: 'linear',
  lazyLoad: 'ondemand',
  adaptiveHeight: true,
  autoplay: true,
  autoplaySpeed: 12000,
  autoplayHoverPause: true,
  mobileFirst: true,
  slidesToScroll: 1,
  nextArrow: '<button class="carousel-control-next" type="button"><span class="carousel-control-next-icon" aria-hidden="true"></span><span class="visually-hidden">Next</span></button>',
  prevArrow: '<button class="carousel-control-prev" type="button"><span class="carousel-control-prev-icon" aria-hidden="true"></span><span class="visually-hidden">Previous</span></button>',
  dots: true,
  responsive: [
    {
      breakpoint: 678,
      settings: {
        slidesToShow: 2,
      }
    },
    {
      breakpoint:1180,
      settings: {
        slidesToShow: 3,
      }
    }
  ]
})