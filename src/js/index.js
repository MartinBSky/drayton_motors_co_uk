import './pages';

//========== Begin Doc Ready ===========
$(document).on("ready", function() {

  // Wrap tables with bootstrap reponsive table class for dynamic pages
  $('.js-table-wrap table').wrap('<div class="table-responsive"></div>');

  // Initialise slider
  $('.slider').slick({
    dots: true,
    infinite: true,
    speed: 500,
    fade: true,
    cssEase: 'linear',
    lazyLoad: 'ondemand',
    adaptiveHeight: true
  });

  $('.carousel > div').addClass('slick-carousel'); // Add class to similar cars
  $('.carousel_aside > div').addClass('slick-carousel_aside'); // Add class to carousels used as aside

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
  });

  $('.slick-carousel_aside').slick({
    dots: true,
    arrows: false,
    infinite: true,
    speed: 500,
    fade: true,
    cssEase: 'linear',
    lazyLoad: 'ondemand',
    adaptiveHeight: true
  });

  if ($.cookie('cookie') !== 'true') {
    $('.cookie-notice').show();
    $(".cookie-notice__close, .cookie-modal__close").on("click",function (e) {
      e.preventDefault();
      $('.cookie-notice').hide();
      $.cookie('cookie', "true", {
        expires: CookiePreferencesExpiryDays,
        path: '/'
      });
    });
  } else {
    $('.cookie-notice').hide();
  }

  // Non-essential Cookies
  $(".non-essential-cookies-checkbox").on("change", function () {
    $.cookie('NonEssentialCookies', $(this).prop("checked"), {
      expires: CookiePreferencesExpiryDays,
      path: '/'
    });
  });

  // CMS Gallery Fancybox
  $('.launch-lightgallery, .image-gallery__link').fancybox({
    protect: true
  });

  // Hide COG validation asterisks when forms are submitted and apply a class to the element insted
  $("form").on("submit", function() {
    $("input.invalid, textarea.invalid, select.invalid").removeClass("invalid");
    $('span[id$="_Validation"]:visible').html('<div class="alert alert-danger" role="alert"><span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span><span class="sr-only">Error:</span> This field is required</div>').prev("input, textarea, select").addClass("invalid");
    if ($(".invalid").length) {
      $("html, body").animate({
        scrollTop: $(".invalid:first").offset().top
      }, 1500);
    }
  });

  // If scroll AND location cookie is set, and the location is the same
  //scroll to the position saved in the scroll cookie
  if ( $.cookie("scroll") !== null && $.cookie("location") !== null
    && $.cookie("location") == $(location).attr("href")) {
    $(document).scrollTop( $.cookie("scroll") );
  }

  // Remember window scroll position for cog forms dropdowns on postback
  $("#Enquiry_Type_Enquiry_Type, #Dealership_Dealership").on("click", function() {
      // Set a cookie that holds the scroll position.
      $.cookie("scroll", $(document).scrollTop() );
      // set a cookie that holds the current location.
      $.cookie("location", $(location).attr("href"));
  });

  // Remember state of cash/monthly price toggle
  $("#payment-type li a").on("click",function() {
      $("#payment-type select:hidden").val("-1");
      var paymentTypeTab = $("#payment-type").tabs("option", "active");
      $.cookie("paymentTypeTab", paymentTypeTab, {path: "/"});
  });
  if ($.cookie("paymentTypeTab")) {
      $("#payment-type").tabs( "option", "active", $.cookie("paymentTypeTab") );
  }

  // Remember window scroll position when finance is updated
  $("#COGWebzationSubmit_V1_WZButton, #COGCodeWeaverSubmit_V1_CWButton").on("click",function(){
      $.cookie("window", $(window).scrollTop(), {path: "/"});
  });
  if ($.cookie("window") && $.cookie("window") > 0){
      $("html,body").scrollTop($.cookie("window"));
      $.removeCookie("window", { path: '/' });
  }

  // Reload page on dropdown change
  $(".js-dd-reload-on-change").on("change", function () {
    var self = $(this);
    window.location.href = self.val();
  });

  // Get Latest Tweets
  $.each( $(".latest-tweets"), function() {

      var tweetContainer = $(this);
      var cogTwitterUrl = "/COG/COGTwitter/getTweets.ashx?";
      var twitterScreenName = $(this).attr("data-twitter-screenname");
      var tweetCount = $(this).attr("data-twitter-count");
      var showImages = $(this).attr("data-twitter-show-images");

      if ( twitterScreenName ) {
          cogTwitterUrl += "ScreenName=" + twitterScreenName + "&";
      }
      if ( tweetCount ) {
          cogTwitterUrl += "TweetCount=" + tweetCount;
      }

      $.ajax({ url: cogTwitterUrl,
          dataType: "json", type: "GET", cache: false, contentType: 'application/json; charset=utf-8',
          error: function (data) {},
          complete: function (data) {},
          beforeSend: function () {},
          success: function (data) {
              var list = '';
              var lid = 0;

              if (data !== null) {
                  $.each(data, function () {
                  var username = this.user.screen_name;
                  var status = this.text.replace(/((https?|s?ftp|ssh)\:\/\/[^"\s\<\>]*[^.,;'">\:\s\<\>\)\]\!])/g, function (url) {
                      return '<a href="' + url + '" target="_blank">' + url + '</a>';
                  }).replace(/\B@([_a-z0-9]+)/ig, function (reply) {
                      return reply.charAt(0) + '<a target="_blank" href="http://twitter.com/' + reply.substring(1) + '">' + reply.substring(1) + '</a>';
                  });

                  function relative_time(time_value) {
                      var values = time_value.split(" ");
                      time_value = values[1] + " " + values[2] + ", " + values[5] + " " + values[3];
                      var parsed_date = Date.parse(time_value);
                      var relative_to = (arguments.length > 1) ? arguments[1] : new Date();
                      var delta = parseInt((relative_to.getTime() - parsed_date) / 1000);
                      delta = delta + (relative_to.getTimezoneOffset() * 60);
                      if (delta < 60) {
                          return 'less than a minute ago';
                      } else if (delta < 120) {
                          return 'about a minute ago';
                      } else if (delta < (60 * 60)) {
                          return (parseInt(delta / 60)).toString() + ' minutes ago';
                      } else if (delta < (120 * 60)) {
                          return 'about an hour ago';
                      } else if (delta < (24 * 60 * 60)) {
                          return 'about ' + (parseInt(delta / 3600)).toString() + ' hours ago';
                      } else if (delta < (48 * 60 * 60)) {
                          return '1 day ago';
                      } else {
                          return (parseInt(delta / 86400)).toString() + ' days ago';
                      }
                  }

                  if ( showImages=="true" ) {
                      list += '<li>' + status + ' <span><a href="http://twitter.com/' + username + '/statuses/' + this.id_str + '" target="_blank">' + relative_time(this.created_at) + '</a></span>';
                      if (this.entities.media){
                          $.each(this.entities.media, function () {
                              if (this.type == "photo"){
                                  list += '<a href="' + this.expanded_url + '"><img src="' + this.media_url + '"></a>';
                              }
                          });
                      }
                      list += '</li>';
                  } else {
                      list += '<li>' + status + ' <span><a href="http://twitter.com/' + username + '/statuses/' + this.id_str + '" target="_blank">' + relative_time(this.created_at) + '</a></span></li>';
                  }
              });
          }
          tweetContainer.html(list);
          tweetContainer.cycle('reinit');
          }
      });
  });

  // Match height
  $('.match-heights').matchHeight();

  // Contact Form - Change .input-type-[type] type attribute
  if( $(".input-type-tel").length ) {
      $(".input-type-tel").attr("type","tel");
  }
  if( $(".input-type-email").length ) {
      $(".input-type-email").attr("type","email");
  }
  if( $(".input-type-number").length ) {
      $(".input-type-number").attr("type","number");
  }


//========== End Doc Ready ===========
});


//========== Begin Window Load ===========
$(window).on("load", function() {
  // Bluesky Lightbox
  if ($("#blueskybox").length) {
      if($.cookie("blueskybox") !== "true"){
          var blueskybox = $('#blueskybox').html();
          $.fancybox.open(blueskybox, {
              parent: "form:first",
              afterClose: function(){
                  $.cookie("blueskybox", "true");
              }
          });
      }
  }
//========== End Window Load ===========
});

// ========= youtube video handler ==========

// Check if youtubePlayer is present.
if (document.querySelector('.yplayer') !== null) {

  // This code loads the IFrame Player API code asynchronously.
  var tag = document.createElement('script');

  tag.src = "https://www.youtube.com/iframe_api";
  var firstScriptTag = document.getElementsByTagName('script')[0];
  firstScriptTag.parentNode.insertBefore(tag, firstScriptTag);

  var players = {};

  // This function creates an <iframe> (and YouTube player)
  // after the API code downloads.
  function onYouTubeIframeAPIReady() {

    // create a YT.Player object for each yplayer element.
    $.each($(".yplayer"), function () {

      var youtubeId = $(this).data('youtube-id');
      var autoplay = $(this).data('youtube-autoplay');

      players[youtubeId] = new YT.Player(youtubeId, {
        height: '1080',
        width: '1920',
        videoId: youtubeId,
        playerVars: {
          autoplay: autoplay,
          controls: 0,
          disablekb: 1,
          loop: 1,
          mute: 1,
          modestbranding: 1,
          rel: 0
        },
        events: {
          "onReady": onPlayerReady(youtubeId),
          'onStateChange': onPlayerStateChange(youtubeId)
        }
      });

    });

  }
}
// ========== End youtube video handler =========

/**
 * Get player object from players array.
 * 
 * @param {string} frameID The data-youtube-id attribute of the DOM el.
 * @return {object} Specific players object. 
 */
function getPlayerObject(frameID) {
  return players[frameID];
}

/**
 * YouTube on player ready function
 * used on player object initialization.
 * 
 * @param {string} frameID The data-youtube-id attr of the DOM el.
 * @return {function} Mute the video.
 */
function onPlayerReady(frameID) {
  return function (event) {
    var player = getPlayerObject(frameID); // player object
    player.mute();
  }
}

/**
 * YouTube on player state change function
 * used on player object initialization.
 * 
 * @param {*} frameID The data-youtube-id attr of the DOM el.
 * @return {function} Play video when ended.
 */
function onPlayerStateChange(frameID) {
  return function (event) {
    var player = getPlayerObject(frameID); // player object
    if(event.data === 0) {   
      // video ended
      player.playVideo();
    }
  }
}

/**
 * Play video by ID.
 * 
 * @param {*} frameID The data-youtube-id attr of the DOM el.
 * @return {void}
 */
function playVideoByID(frameID) {
  var player = getPlayerObject(frameID); // player object
  player.playVideo();
}

/**
 * Pause video by ID.
 * 
 * @param {*} frameID The data-youtube-id attr of the DOM el.
 * @return {void}
 */
function pauseVideoByID(frameID) {
  var player = getPlayerObject(frameID); // player object
  player.pauseVideo();
}

/**
 * Slick slider video next handler
 * used to play/pause YouTube video.
 * 
 * @return {void}
 */
function sliderYouTubeHandlerNext(event, slick, currentSlide, nextSlide){
  var currentSlide = slick.$slides[currentSlide];
  var nextSlide = slick.$slides[nextSlide];
  var currentSlideIframeID = $(currentSlide).find("iframe").attr("id");
  var nextSlideIframeID = $(nextSlide).find("iframe").attr("id");
  var currentHasIframe = ($(currentSlide).find("iframe").length > 0) ? true : false;
  var nextHasIframe = ($(nextSlide).find("iframe").length > 0) ? true : false;
  
  if (currentHasIframe) {
    pauseVideoByID(currentSlideIframeID);
  }
  if (nextHasIframe) {
    playVideoByID(nextSlideIframeID);
  }
}

/**
 * Slick slider video load handler
 * used to play YouTube video if first.
 * 
 * @return {void}
 */
function sliderYouTubeHandlerLoad(event, slick, currentSlide, nextSlide) {
  var currentSlide = slick.$slides[currentSlide];
  var currentHasIframe = ($(currentSlide).find("iframe").length > 0) ? true : false;

  if (currentHasIframe) {
    playVideoByID(currentHasIframe);
    console.log("current has iframe");
  }
}

/**
 * Call sliderYouTubeHandlerNext on 
 * slick slider beforeChange.
 */
$('.slider').on('beforeChange', function (event, slick, currentSlide, nextSlide) {
  sliderYouTubeHandlerNext(event, slick, currentSlide, nextSlide);
});

/**
 * Call sliderYouTubeHandlerLoad on 
 * slick slider on init.
 */
$('.slider').on('init', function (event, slick, currentSlide, nextSlide) {
  sliderYouTubeHandlerLoad(event, slick, currentSlide, nextSlide);
});