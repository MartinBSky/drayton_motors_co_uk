<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Offers.CogCmsOfferInline.html '
  ' Example usage: '
%>
<!-- start: inline offer -->
<div class="col-12">
    <bsk-inline-offer-card offer-title="<%= offer.Title %>"
        offer-finance-details="<%= If(offer.FinanceDetails.Any(), returnKeyValuePairStringified(offer.FinanceDetails), "") %>"
        offer-body="<%= offer.body %>"
        offer-url="<%= offer.CallToActionUrl %>"
        offer-image="<%=offer.Image %>"
        line-clamp-length="3">
    </bsk-inline-offer-card>
</div>
<!-- end: inline offer -->