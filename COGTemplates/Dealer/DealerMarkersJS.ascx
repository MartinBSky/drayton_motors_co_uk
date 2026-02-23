
<asp:Literal ID="Dealerships_ID"
    runat="server"
    visible="false" />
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
<asp:Literal ID="Latitude"
    runat="server"
    visible="false" />
<asp:Literal ID="Longitude"
    runat="server"
    visible="false" />
<%
  'Sanitise Dealer Name for URL'
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName
%>
// Start Marker Repeat
var latLng<%=Dealerships_ID.Text%> = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
LatLngList.push( new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>) );
var currentInfoWindow = null;
var contentString<%=Dealerships_ID.Text%> = "<strong class=\"map-heading\"><%=DealershipName.Text%></strong><br><%=DealershipAddress1.Text%><br><%=DealershipAddress2.Text%><br><%=DealershipTown.Text%><br><%=DealershipPostcode.Text%><br><strong>Tel: <%=DealershipPhone.Text%></strong>
<p><a class=\"btn
        btn-primary\"
        href=\"/locations/<%=Dealerships_ID.Text%>/<%=urlName%>/\">Directions</a></p>";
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
if (currentInfoWindow != null) {
currentInfoWindow.close();
}
infowindow<%=Dealerships_ID.Text%>.open(map, marker<%=Dealerships_ID.Text%>);
currentInfoWindow = infowindow<%=Dealerships_ID.Text%>;
});
// End Marker Repeat