<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Offers.CogCmsOfferForList.html '
  ' Example usage: '
%>
<!-- start: offer for list -->
<div class="col-12 col-md-6 col-lg-4">
    <bsk-offer-card is="btn-link"
        img-src="<%=offer.ListImage %>"
        title="<%=offer.ListTitle %>"
        offer-url="<%=offer.Url %>"
        offer-text="<%=offer.Synopsis %>"
        offer-price="£<%=FormatNumber(offer.Price) %>"
        button-text="View Offer">
    </bsk-offer-card>
</div>
<!-- end: offer for list -->