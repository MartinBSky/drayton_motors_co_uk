$(document).ready(function() {
	
	toggleListGrid();
	
	
	// Use vehicle title to create alt for the vehicle image
	$(".used-list-vehicle").each(function () {
		var altText = $(this).find('.used-list-summary h2 a').text();
		$(this).find('.used-list-vehicle-image img').attr("alt", altText + " at #sitename#");
	});
	
	
	// Match height for grid view
	$('.grid-view .used-list-vehicle').matchHeight({
		byRow: true,
	});
	$('.grid-view .used-list-vehicle-wrap').matchHeight({
		byRow: true,
	});
	
});


// Toggle list/grid view in used results
function toggleListGrid() {
	if ( localStorage.getItem("view") == "Grid" ){
		$('body').addClass('grid-view');
		$('.grid-view .used-list-vehicle-wrap').matchHeight();
		$('.grid-view .used-list-vehicle').matchHeight();	
	}
	else {
		$('body').removeClass('grid-view');
		$('.used-list-vehicle-wrap, .used-list-vehicle').removeAttr("style");
	}
	$('.grid-toggle').on( "click", function() {
		localStorage.setItem("view", "Grid");
		$('body').addClass('grid-view');
		$('.grid-view .used-list-vehicle-wrap').matchHeight();
		$('.grid-view .used-list-vehicle').matchHeight();
	});	
	$('.list-toggle').on( "click", function() {
		localStorage.setItem("view", "List");
		$('body').removeClass('grid-view');
		$('.used-list-vehicle-wrap, .used-list-vehicle').removeAttr("style");
	});	
}