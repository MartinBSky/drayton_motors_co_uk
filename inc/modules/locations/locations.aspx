<section id="find-us">
    <div class="container-fluid">
        <div class="row">
            <div class="col">
                <fieldset id="find">
                    <legend>Find Your Nearest Branch</legend>
                    <p>Select your nearest branch and enter your postcode for directions.</p>
                    <div class="mb-3">
                        <select class="form-control"
                            id="locations">
                            <option value="">Select a Location...</option>
                            <COG:COGDealerRepeater_V1 ID="DealerSelectOptions"
                                runat="server"
                                Template="/COGTemplates/Dealer/DealerSelectOptions.ascx"
                                LoadOnPostBack="True" />
                        </select>
                    </div>
                    <div class="mb-3">
                        <COG:COGFormField_V1 ID="postcode"
                            runat="server"
                            FieldType="TextBox"
                            watermark="Enter Your Postcode..."
                            cssClass="form-control" />
                    </div>
                    <input type="button"
                        value="Get Directions"
                        id="get-directions"
                        class="btn btn-primary">
                </fieldset>
            </div><!-- Col End -->
        </div><!-- Row End -->
    </div><!-- Container End -->
    <div id="map-canvas"></div>
</section>
<script>

	$(document).ready(function() {							   						   
		initializeFindBranch();
	});
	
	function initializeFindBranch(){
		
		// Set map marker image
		var markerImage = '/img/find-us/marker.png';
	
		var LatLngList = new Array;	
		var isDraggable = !('ontouchstart' in document.documentElement);	
		var myOptions = {
			mapTypeId: google.maps.MapTypeId.ROADMAP,
			maxZoom: 14,
			scrollwheel: false,
			//draggable: isDraggable
		}		
		var map = new google.maps.Map(document.getElementById("map-canvas"), myOptions);
		
		<COG:COGDealerRepeater_V1 ID="DealerMarkersJS_3" runat="server" Template="/COGTemplates/Dealer/DealerMarkersJS.ascx" LoadOnPostBack="True" />

		var bounds = new google.maps.LatLngBounds ();
		for (var i = 0, LtLgLen = LatLngList.length; i < LtLgLen; i++) {
		  bounds.extend (LatLngList[i]);
		}
		map.fitBounds (bounds);

	}
	
	var code = null;
	$('#postcode_postcode').keypress(function(e){
		code = (e.keyCode ? e.keyCode : e.which);
		if (code == 13){
			goToDealershipDetails();
			e.preventDefault();	
		}            
	});
	
	$('#get-directions').click(function() {	
		goToDealershipDetails();				
		return false;
	});
	
	function goToDealershipDetails(){
		var directionsPostcode = $('#postcode_postcode').val();
		var dealerID = $('#locations').val()
		var baseUrl = location.protocol + '//' + location.host;
		
		if (dealerID == ""){				
			$('#locations').addClass("invalid");
		} else {				
			if (directionsPostcode != "Enter Your Postcode..."){
				var url = baseUrl + $('#locations').val() + "?Postcode=" + directionsPostcode;					
			} else {
				var url = baseUrl + $('#locations').val();		
			}
			window.location.href = url;	
		}
			
	}
</script>