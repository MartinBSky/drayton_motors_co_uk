<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGDealerDetailsLoader.vb" Inherits="COGDealerDetailsLoader" %>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title></title>
  <meta name="description" content="">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>
  <script>
    window.dataLayer.push({
      'pageType': 'Dealership Details' 
    });
  </script>
</head>
<body class="page page_dealership-details">
  <form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
  <asp:Literal ID="DealerID" runat="server" visible="false" /> 
  <asp:Literal ID="Dealerships_ID" runat="server" visible="false" />  
  <asp:Literal ID="DealershipName" runat="server" visible="false" />
  <asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
  <asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
  <asp:Literal ID="DealershipAddress3" runat="server" visible="false" />
  <asp:Literal ID="DealershipTown" runat="server" visible="false" />
  <asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
  <asp:Literal ID="DealershipPhone" runat="server" visible="false" />
  <asp:Literal ID="DealershipManufacturers" runat="server" visible="false" />
  <asp:Literal ID="Latitude" runat="server" visible="false" />
  <asp:Literal ID="Longitude" runat="server" visible="false" />
  
  <asp:Literal ID="GenericHTML1" runat="server" visible="false" />
  <asp:Literal ID="GenericHTML2" runat="server" visible="false" />
  <asp:Literal ID="GenericHTML3" runat="server" visible="false" />
  <asp:Literal ID="GenericHTML4" runat="server" visible="false" />
  <asp:Literal ID="GenericHTML5" runat="server" visible="false" />

  <%
    ' Sanitise Dealer Name for URL '
    Dim urlName As String = DealershipName.Text.ToLower()
    urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
    urlName = Regex.Replace(urlName, "\s+", " ").Trim()
    urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
    urlName = Regex.Replace(urlName, "\s", "-")
    urlName = urlName
  %>

  <!--#include file="/inc/tracking/schema/dealership.aspx" -->

  <!--#include file="/inc/components/header.aspx" -->
      
  <main class="main page__main" id="main">

    <div class="container">

      <h1><%=DealershipName.Text%></h1>
        
      <div id="map-canvas"></div>
        
      <%If Request("COGPostcode") <> "" Then %>
        <div id="directions-panel"></div>  
      <% End If %>           	

      <address><strong><%=DealershipName.Text%>, </strong><br>
      <% If Not DealershipAddress1.Text = "" Then %><%=DealershipAddress1.Text%>, <br><% End If %>
      <% If Not DealershipAddress2.Text = "" Then %><%=DealershipAddress2.Text%>, <br><% End If %>
      <%=DealershipTown.Text%>, <br>
      <%=DealershipPostcode.Text%></address>
      <p>Tel: <a href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>" class="gtm-track--tel gtm-track--tel_<%=Dealerships_ID.Text%>"><%=DealershipPhone.Text%></a></p>
      <p><a class="btn btn--primary" href="/contact-us/?Dealership=<%=Dealerships_ID.Text%>">Contact Us</a></p>
      
      <fieldset>
        <legend>Get Directions:</legend>
        <label>
          Your Postcode:
          <COG:COGFormField_V1 ID="postcode" runat="server" FieldType="TextBox" watermark="Enter Your Postcode..."  />
          <input type="button" value="Get Directions" id="get-directions" class="btn btn--primary gtm-track--btn_directions">
        </label>
      </fieldset>
        
      <!--#include file="/inc/modules/search/speedy-search.aspx" -->	            
              
    </div>    
          
  </main>
    
  <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

  <COG:GoogleMapsAPIKey runat="server" ID="GoogleMapsAPIKey" />

  <script>  	
  // Set map marker image
  var markerImage = '/img/find-us/marker.png';
  
  $(document).ready(function() {

    $("#postcode_postcode").prop('disabled', false);							   
    initializeMap();

    function getDirections(){
      var postcode = $("#postcode_postcode").val();
      window.location.href = window.location.pathname+"?"+$.param({'COGPostcode':postcode})	
    }
    var code = null;
    $("#postcode_postcode").keypress(function(e){
      code = (e.keyCode ? e.keyCode : e.which);
      if (code == 13){
        getDirections();
        e.preventDefault();	
      }
    });
    $("#get-directions").click(function() {
      getDirections();
    });

  });
  
  <% If Request("COGPostcode") <> "" Then %>
  
    function initializeMap(){
      
      var directionDisplay;
      var directionsService = new google.maps.DirectionsService();
      directionsDisplay = new google.maps.DirectionsRenderer({suppressInfoWindows: true});
      
      var LatLngList = new Array;
      var myLatlng = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
      var myOptions = {
        zoom: 13,
        center: myLatlng,
        mapTypeId: google.maps.MapTypeId.ROADMAP
      }
    
      var map = new google.maps.Map(document.getElementById("map-canvas"), myOptions);

      directionsDisplay.setMap(map);
      directionsDisplay.setPanel(document.getElementById('directions-panel'));
      
      var start = "<%=Request("COGPostcode")%>";
      var end = "<%=Latitude.Text%>,<%=Longitude.Text%>";
      var request = {
        origin:start,
        destination:end,
        travelMode: google.maps.DirectionsTravelMode.DRIVING
      };
      directionsService.route(request, function(response, status){
        if (status == google.maps.DirectionsStatus.OK){
          directionsDisplay.setDirections(response);
        }
      });

      var latLng<%=DealerID.Text%> = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
      LatLngList.push( new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>) );
      
      var contentString<%=DealerID.Text%> = '<strong class="map-heading"><%=DealershipName.Text%></strong><br><%=DealershipAddress1.Text%><br><%=DealershipAddress2.Text%><br><%=DealershipTown.Text%><br><%=DealershipPostcode.Text%><br><strong>Tel: <%=DealershipPhone.Text%></strong>';
      
      var infowindow<%=DealerID.Text%> = new google.maps.InfoWindow({
        content: contentString<%=DealerID.Text%>
      });
      
      var marker<%=DealerID.Text%> = new google.maps.Marker({
        position: latLng<%=DealerID.Text%>,
        map: map,
        icon: markerImage,
        title: "<%=DealershipName.Text%>"
      });
      
      google.maps.event.addListener(marker<%=DealerID.Text%>, 'click', function() {
        infowindow<%=DealerID.Text%>.open(map, marker<%=DealerID.Text%>);
      });
    }

  <% Else %>

    function initializeMap(){

      var LatLngList = new Array;
      var myLatlng = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
      var myOptions = {
        zoom: 13,
        center: myLatlng,
        mapTypeId: google.maps.MapTypeId.ROADMAP
      }

      var map = new google.maps.Map(document.getElementById("map-canvas"), myOptions);

      var latLng<%=DealerID.Text%> = new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>);
      LatLngList.push( new google.maps.LatLng(<%=Latitude.Text%>,<%=Longitude.Text%>) );
      
      var contentString<%=DealerID.Text%> = '<strong class="map-heading"><%=DealershipName.Text%></strong><br><%=DealershipAddress1.Text%><br><%=DealershipAddress2.Text%><br><%=DealershipTown.Text%><br><%=DealershipPostcode.Text%><br><strong>Tel: <%=DealershipPhone.Text%></strong>';
      
      var infowindow<%=DealerID.Text%> = new google.maps.InfoWindow({
        content: contentString<%=DealerID.Text%>
      });

      var marker<%=DealerID.Text%> = new google.maps.Marker({
        position: latLng<%=DealerID.Text%>,
        map: map,
        icon: markerImage,
        title: "<%=DealershipName.Text%>"
      });

      google.maps.event.addListener(marker<%=DealerID.Text%>, 'click', function() {
        infowindow<%=DealerID.Text%>.open(map, marker<%=DealerID.Text%>);
      });
    }

  <% End If %>
  </script>

</body>
</html>