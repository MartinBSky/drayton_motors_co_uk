const YTPlayer = require('yt-player')

const ytPlayersElemenmts = document.getElementsByClassName('ytplayer')
const ytPlayers = {}

if (ytPlayersElemenmts.length > 0) {
  Array.from(ytPlayersElemenmts).forEach(el => {
    const youtubeId = el.dataset.youtubeId
    const autoplay = el.dataset.youtubeAutoplay === 'true'

    const player = new YTPlayer(el, {
      controls: 0,
      autoplay,
      related: false,
      modestBranding: true,
    })

    player.mute()

    player.load(youtubeId, autoplay)

    // Loop
    player.on('ended', () => {
      player.play()
    })

    ytPlayers[youtubeId] = player;
  })
}

/**
   * Get player object from ytPlayers array.
   * 
   * @param {string} frameID The data-youtube-id attribute of the DOM el.
   * @return {object} Specific ytPlayers object. 
   */
function getPlayerObject(frameID) {
  return ytPlayers[frameID];
}

/**
 * Play video by ID.
 * 
 * @param {*} frameID The data-youtube-id attr of the DOM el.
 * @return {void}
 */
function playVideoByID(frameID) {
  const player = getPlayerObject(frameID); // player object
  player.play();
}

/**
 * Pause video by ID.
 * 
 * @param {*} frameID The data-youtube-id attr of the DOM el.
 * @return {void}
 */
function pauseVideoByID(frameID) {
  const player = getPlayerObject(frameID); // player object
  player.pause();
}

function sliderYouTubeHandlerNext(event, slick, currentSlide, nextSlide) {
  const currentSlickSlide = slick.$slides[currentSlide];
  const nextSlickSlide = slick.$slides[nextSlide];

  const currentSlideIframeID = $(currentSlickSlide).find("iframe").attr("id");
  const nextSlideIframeID = $(nextSlickSlide).find("iframe").attr("id");

  const currentHasIframe = ($(currentSlickSlide).find("iframe").length > 0) ? true : false;
  const nextHasIframe = ($(nextSlickSlide).find("iframe").length > 0) ? true : false;

  if (currentHasIframe) {
    pauseVideoByID(currentSlideIframeID);
  }
  if (nextHasIframe) {
    playVideoByID(nextSlideIframeID);
  }
}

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
$('.slider').on('beforeChange', sliderYouTubeHandlerNext)

/**
 * Call sliderYouTubeHandlerLoad on 
 * slick slider on init.
 */
$('.slider').on('init', sliderYouTubeHandlerLoad)