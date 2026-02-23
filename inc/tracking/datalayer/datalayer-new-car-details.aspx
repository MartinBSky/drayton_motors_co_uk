<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
    'dataLayerLoad': true,
    'pageType': 'New Car Details',
    'vehicle' : [{
      'stockType' : 'New',
      'make' : '<%=_cogCmsNewCarModel.DataManufacturer%>',
      'model' : '<%=_cogCmsNewCarModel.Title%>',
      'price' : '<%=_cogCmsNewCarModel.Price%>',
      'image' : '<% If not String.IsNullOrEmpty(_cogCmsNewCarModel.MainImage) Then %><%=_cogCmsNewCarModel.MainImage%>?width=900<% End If %>',
      'hasCapData' : '<%=_cogCmsNewCarModel.HasCapData%>'
    }]
  });
</script>