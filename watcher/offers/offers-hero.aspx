<%
Dim filterName = Request("filter") + " "
Dim offerCount = GetFilteredOffers().Count()
%>
<!-- hero : START -->
<bsk-page-hero-img title="${data.global.franchise} <%= filterName %> Offers"
    body-text="We have <%=offerCount%> offers available">
</bsk-page-hero-img>
<!-- hero : END -->