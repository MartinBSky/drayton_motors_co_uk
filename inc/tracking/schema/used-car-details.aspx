<script type="application/ld+json">
{
  "@context" : "https://schema.org",
  "@type" : "Car",
  "productID":"<%=Auto_ID.Text%>",
  "vehicleIdentificationNumber":"<%=VIN.Text%>",
  "sku" : "<%=Stock_ID.Text %>",
  "name" : "<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %>",
  "description":"<%=Options.Text.Replace("""","\""") %>",
  <% If COGUsedURL.Text <> "" Then %>
  "url" : "<%=COGUsedURL.Text %>",
  <% End If %>
  "image" : "<% If Images.ImageURL.Contains("cognoimage") Then %><% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %><% End If %><%=Images.ImageURL%>",
  "brand": {
    "@type": "Brand",
    "name": "<%=Manufacturer.Text %>"
  },
  "model" : "<%=Model.Text %>",
  "vehicleConfiguration" : "<%=Version.Text %>",
  "vehicleModelDate": "<%=RegYear.Text %>",
  "itemCondition": "<% If isNewCar.Text = "True" Then%>http://schema.org/NewCondition<%Else%>http://schema.org/UsedCondition<%End If%>",
  "vehicleInteriorType": "<%=InteriorTrim.Text %>",
  "vehicleInteriorColor": "<%=InteriorColour.Text %>",
  "mileageFromOdometer": {
    "@type": "QuantitativeValue",
    "value": "<%=Mileage.Text.Replace(",","") %>",
    "unitCode": "SMI"
  },
  "color" : "<%=Colour.Text %>",
  "bodyType": "<%=BodyType.Text %>",
  "vehicleEngine" : {
    "@type" : "EngineSpecification",
    "fuelType" : "<%=FuelType.Text %>"
  },
  "vehicleTransmission": "<%=Transmission.Text %>",
  "numberOfDoors" : "<%=Doors.Text %>",
  "vehicleSeatingCapacity": "<%=Seats.Text %>",
  "offers": [
    {
      "@type": "Offer",
      "price": "<%=Price.Text.Replace(",","") %>",
      "priceCurrency": "GBP",
      <% If IsReserved.Text = "True" Then %>"availability": "https://schema.org/OutOfStock"<% Else %>"availability": "https://schema.org/InStock"<% End If %>
    }
  ]
}
</script>