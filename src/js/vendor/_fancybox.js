import '@fancyapps/fancybox'
import Cookies from 'js-cookie'

$.fancybox.defaults.parentEl = "form:first";
$.fancybox.defaults.buttons = ["close"];

$(window).on("load", function () {

	// Bluesky Lightbox
	if ($("#blueskybox").length) {
		if (Cookies.get("blueskybox") !== "true") {
			var blueskybox = $('#blueskybox').html()
			$.fancybox.open(blueskybox, {
				parent: "form:first",
				afterClose: function () {
					Cookies.set("blueskybox", "true")
				}
			})
		}
	}
	
})


$( ".image-gallery__link" ).each(function( index ) {
	$( this ).attr('data-fancybox', 'images');
});