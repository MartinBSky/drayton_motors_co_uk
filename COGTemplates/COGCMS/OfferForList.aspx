<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Offers.CogCmsOfferForList.html '
  ' Example usage: '
%>
<!-- start: offer for list -->
<bsk-offer-card is="btn-link"
    img-src="<%= offer.ListImage %>?width=400&amp;height=200&amp;scale=both&amp;mode=crop"
    title="<%= offer.ListTitle %>"
    offer-url="<%= offer.Url %>"
    offer-text="<%= offer.Synopsis %>"
    offer-price="£<%= FormatNumber(offer.Price) %>"
    button-text="View Offer"
    data-test="<%= offer.TagsAsString %>">
</bsk-offer-card>
<!-- end: offer for list -->