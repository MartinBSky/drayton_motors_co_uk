<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
    'dataLayerLoad': true,
    'enquiryType': 'Valuation Request',
    'dealer': '<asp:Literal ID="Dealership" runat="server" />',
    'vehicle' : [{
      'currentMake': '<asp:Literal ID="CarMake" runat="server" />',
      'currentModel': '<asp:Literal ID="CarModel" runat="server" />',
      'currentFuel': '<asp:Literal ID="CarFuelType" runat="server" />',
      'currentReg': '<asp:Literal ID="CarReg" runat="server" />'
    }]
  });
</script>