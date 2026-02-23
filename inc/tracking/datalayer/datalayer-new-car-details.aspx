<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
    'dataLayerLoad': true,
    'pageType': 'New Car Details',
    'vehicle' : [{
      'stockType' : 'New',
      'make' : '<%=_cogCmsNewModel.DataManufacturer%>',
      'model' : '<%=_cogCmsNewModel.Title%>',
      'price' : '<%=_cogCmsNewModel.Price%>',
      'image' : '<% If not String.IsNullOrEmpty(_cogCmsNewModel.MainImage) Then %><%=_cogCmsNewModel.MainImage%>?width=900<% End If %>',
      'hasCapData' : '<%=_cogCmsNewModel.HasCapData%>'
    }]
  });
</script>