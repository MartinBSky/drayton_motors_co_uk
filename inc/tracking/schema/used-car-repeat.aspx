

<script type="application/ld+json">
{
  "@context" : "https://schema.org",
  "@type" : "Car",
  "name" : "<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %>",
  <% If COGUsedURL.Text <> "" Then %>
  "url" : "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %><%=COGUsedURL.Text %>",
  <% End If %>
  "image" : "<% If Images.ImageURL.Contains("cognoimage") Then %><% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %><% End If %><%=Images.ImageURL%>",
  "manufacturer" : "<%=Manufacturer.Text %>",
  "brand" : "<%=Manufacturer.Text %>",
  "model" : "<%=Model.Text %>",
  "vehicleConfiguration" : "<%=Version.Text %>",
  "color" : "<%=Colour.Text %>",
  "fuelType" : "<%=FuelType.Text %>",
  "vehicleTransmission" : "<%=Transmission.Text %>",
  "modelDate" : "<%=RegYear.Text %>",
  "description" : "<%=Options.Text.Replace("""","\""") %>",
  "seatingCapacity" : "<%=Seats.Text %>",
  "numberOfDoors" : "<%=Doors.Text %>",
  "bodyType" : "<%=BodyType.Text%>",
  "sku" : "<%=Stock_ID.Text%>",
  "offers": {
    "@type": "Offer",
    <% If IsReserved.Text = "True" Then %>
    "availability": "https://schema.org/OutOfStock",
    <% Else %>
    "availability": "https://schema.org/InStock",
    <% End If %>
    "price": "<%=Price.Text.Replace(",","") %>",
    "priceCurrency": "GBP",
    <% If COGUsedURL.Text <> "" Then %>
    "url" : "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %><%=COGUsedURL.Text %>",
    <% End If %>
    "seller": {
      "@type": "Organization",
      "name": "<%=Website_Name.Text%>"
    }
  }
}
</script>

