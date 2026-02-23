<%
  VehicleLocationData.DealerID = DealerID.Text
  VehicleLocationData.LoadData()
%>

<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
    'dataLayerLoad': true,
    'pageType': 'Used Car Details',

    'items' : [{
      'item_id' : '<%=Stock_ID.Text%>',
      'item_brand' : '<%=Manufacturer.Text%>',
      'item_name' : '<%=Model.Text%>',
      'item_variant' : '<%=Version.Text%>',
      'price' : '<% If POA.Text = "True" Then%>POA<% Else %><%=Price.Text.Replace(",", "") %><% End If %>',
      'item_category' : '<% If IsNewCar.Text = "True" Then%>New<% Else %>Used<% End If %>', 
      'location_id' : '<%=DealerID.Text%>',
    }],

    'vehicle' : [{
      'stockType' : 'Used',
      'stockId' : '<%=Stock_ID.Text%>',
      'make' : '<%=Manufacturer.Text%>',
      'model' : '<%=Model.Text%>',
      'version' : '<%=Version.Text%>',
      'price' : '<% If POA.Text = "True" Then%>POA<% Else %><%=Price.Text.Replace(",", "") %><% End If %>',
      'colour' : '<%=Colour.Text%>',
      'transmission' : '<%=Transmission.Text%>',
      'fuelType' : '<%=FuelType.Text%>',
      'bodyType' : '<%=BodyType.Text%>',
      'image' : '<%=Images.ImageURL%>',
      'imageCount' : '<%=imageCount%>',
      'imagePlaceholder' : '<% If imageCount < 2 Then%>True<%Else%>False<% End If %>',
      'dis' : '<%=DaysInStock.Text%>',
      'da' : '<%=DateAdded.Text%>',
      'lmd' : '<%=LastModifiedDate.Text%>',
      'templateType' : '<%=pageTemplate%>',
      <COG:COGDealerRepeater_V1 ID="VehicleLocationData" runat="server" Template="/COGTemplates/Dealer/VehicleLocationDataLayer.ascx" />
    }]
  });
</script>