<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
  'dataLayerLoad': true,
  'pageType': 'Search',
  'searchCriteria' : [{
    'stockType' : 'Used',
    <% If Not Request.QueryString() Is Nothing Then %>
      <% If Request.QueryString("COGDealerID") <> "" Then %>
        'dealershipId' : '<%=Replace(Request.QueryString("COGDealerID"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGManufacturer") <> "" Then %>
        'make' : '<%=Replace(Request.QueryString("COGManufacturer"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGModel") <> "" Then %>
        'model' : '<%=Replace(Request.QueryString("COGModel"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGVersion") <> "" Then %>
        'version' : '<%=Replace(Request.QueryString("COGVersion"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGPriceFrom") <> "" Then %>
        'priceFrom' : '<%=Replace(Request.QueryString("COGPriceFrom"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGPriceTo") <> "" Then %>
        'priceTo' : '<%=Replace(Request.QueryString("COGPriceTo"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGFinancePriceFrom") <> "" Then %>
        'financePriceFrom' : '<%=Replace(Request.QueryString("COGFinancePriceFrom"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGFinancePriceTo") <> "" Then %>
        'financePriceTo' : '<%=Replace(Request.QueryString("COGFinancePriceTo"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGColourGroup") <> "" Then %>
        'colour' : '<%=Replace(Request.QueryString("COGColourGroup"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGTransmission") <> "" Then %>
        'transmission' : '<%=Replace(Request.QueryString("COGTransmission"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGFuelType") <> "" Then %>
        'fuelType' : '<%=Replace(Request.QueryString("COGFuelType"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGBodyType") <> "" Then %>
        'bodyType' : '<%=Replace(Request.QueryString("COGBodyType"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGOrderBy") <> "" Then %>
        'orderBy' : '<%=Replace(Request.QueryString("COGOrderBy"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGMileageFrom") <> "" Then %>
        'mileageFrom' : '<%=Replace(Request.QueryString("COGMileageFrom"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGMileageTo") <> "" Then %>
        'mileageTo' : '<%=Replace(Request.QueryString("COGMileageTo"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("COGVehicleAge") <> "" Then %>
        'vehicleAge' : '<%=Replace(Request.QueryString("COGVehicleAge"), "-1", "")%>',
      <% End If %>
    <% End If %>
    }]
  });
</script>