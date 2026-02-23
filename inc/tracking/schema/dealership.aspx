<script type='application/ld+json'>
{
  "@context": "https://schema.org/",
  "@type": "AutoDealer",
  "name": "<%=DealershipName.Text%>",
  "url": "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %>/locations/<%=Dealerships_ID.Text%>/<%=urlName%>/",
  "logo": "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %>/img/header/logo.png",
  "image": "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %>/img/find-us/dealership/<%=Dealerships_ID.Text %>.jpg",

  "address": {
    "@type": "PostalAddress",
    "streetAddress": "<%=DealershipAddress1.Text%><% If Not DealershipAddress2.Text = "" Then %>, <%=DealershipAddress2.Text%><% End If %><% If Not DealershipAddress3.Text = "" Then %>, <%=DealershipAddress3.Text%><% End If %>",
    "addressLocality": "<%=DealershipTown.Text%>",
    "postalCode": "<%=DealershipPostcode.Text%>"
  },
  "telephone": "<%=DealershipPhone.Text%>",
  <% If Latitude.Text <> "" And Longitude.Text <> "" Then %>
  "geo": {
    "@type": "GeoCoordinates",
    "latitude": "<%=Latitude.Text %>",
    "longitude": "<%=Longitude.Text %>"
  }
  <% End If %>
}
</script>
