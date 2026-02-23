import './pages';
import './modules'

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