
<asp:Literal ID="DealershipName"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress1"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress2"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipTown"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipPostcode"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipPhone"
    runat="server"
    visible="false" />
<asp:Literal ID="Dealerships_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="Latitude"
    runat="server"
    visible="false" />
<asp:Literal ID="Longitude"
    runat="server"
    visible="false" />
<%
  ' Sanitise Dealer Name for URL '
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName
%>
<div id="map-canvas"></div>
<script>
	// Set map marker image
	var markerImage = '/img/find-us/marker.png';
  
	google.maps.event.addDomListener(window, "load", function(){
		initializeMap();														  
	});
	
	function initializeMap(){
		
		var LatLngList = new Array;
		var myLatlng = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
		var myOptions = {
			zoom: 13,
			center: myLatlng,
			mapTypeId: google.maps.MapTypeId.ROADMAP
		}

		var map = new google.maps.Map(document.getElementById("map-canvas"), myOptions);
		
		var listenerHandle = google.maps.event.addListener(map, 'idle', function() {
			$("#map-canvas").prependTo($("#map-canvas-placeholder"));
			google.maps.event.removeListener(listenerHandle);
		});		

		var latLng<%=Dealerships_ID.Text%> = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
		LatLngList.push( new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>) );
		
		var contentString<%=Dealerships_ID.Text%> = '<strong class="map-heading"><%=DealershipName.Text%></strong><br><%=DealershipAddress1.Text%><br><%=DealershipAddress2.Text%><br><%=DealershipTown.Text%><br><%=DealershipPostcode.Text%><br><strong>Tel: <%=DealershipPhone.Text%></strong>';
		
		var infowindow<%=Dealerships_ID.Text%> = new google.maps.InfoWindow({
			content: contentString<%=Dealerships_ID.Text%>
		});
		
		var marker<%=Dealerships_ID.Text%> = new google.maps.Marker({
			position: latLng<%=Dealerships_ID.Text%>,
			map: map,
			icon: markerImage,
			title: "<%=DealershipName.Text%>"
		});
		
		google.maps.event.addListener(marker<%=Dealerships_ID.Text%>, 'click', function() {
			infowindow<%=Dealerships_ID.Text%>.open(map, marker<%=Dealerships_ID.Text%>);
		});		
		
		$( "#location" ).on( "click", function( event, ui ) {
			google.maps.event.trigger(map, 'resize');
		});
	}

</script>