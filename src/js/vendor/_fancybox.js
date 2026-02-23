import '@fancyapps/fancybox'
import Cookies from 'js-cookie'

$(window).on("load", function () {
	// Bluesky Lightbox
	if ($("#blueskybox").length) {
		if (Cookies.get("blueskybox") !== "true") {
			var blueskybox = $('#blueskybox').html()
			$.fancybox.defaults.parentEl(blueskybox, {
				parent: "form:first",
				touch: false,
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

