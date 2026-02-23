<script runat="server">
  ReadOnly _cogCmsOffersSectionTags As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("")
</script>
<%

Dim tagsArray As IEnumerable(Of String) = _cogCmsOffersSectionTags.Select(Function(offer) offer.TagsAsString)
Dim allTagsAsAStringCombined As String = String.Join(",", tagsArray)
Dim brandToFilterBy As String = Request.QueryString("brand")
Dim filteredOffers As IEnumerable(Of CogCmsOfferForList)

If String.IsNullOrEmpty(brandToFilterBy) Then
  filteredOffers = _cogCmsOffersSection.Offers
Else
  filteredOffers = _cogCmsOffersSection.Offers.Where(Function(offer) LCase(offer.TagsAsString).Contains(LCase(brandToFilterBy)))
End If

%>
<section class="section">
    <div class="container-xxl mb-5">
        <div class="row">
            <div class="col-12 col-md-4 col-lg-3 mb-3">
                <div class="card">
                    <div class="card-header">
                        <h2 class="card-title h5">Filter Offers</h2>
                    </div>
                    <div class="card-body">
                        <bsk-list-page-filters is="aside"
                            filters="<%= allTagsAsAStringCombined %>"
                            franchise-filters="Audi,BMW,Mercedes-Benz"
                            ajax-target="#repeater-col">
                        </bsk-list-page-filters>
                    </div>
                </div>
            </div>
            <div class="col-12 col-md-8 col-lg-9"
                id="repeater-col">
                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 <%= If(Not _cogCmsOffersSection.Offers.Any(), "h-100", "")%>">
                    <% If filteredOffers.Any() Then %>
                    <% For Each offer In filteredOffers %>
                    <bsk-offer-card img-src="<%= offer.ListImage %>"
                        title="<%= offer.ListTitle %>"
                        offer-url="<%= offer.Url %>"
                        offer-text="<%= offer.Synopsis %>"
                        offer-price="£<%= FormatNumber(offer.Price) %>"
                        button-text="View Offer"
                        data-test="<%= offer.TagsAsString %>">
                    </bsk-offer-card>
                    <% Next %>
                    <% If Not String.IsNullOrEmpty(_cogCmsOffersSection.PagerHtml) Then %>
                    <div class="CogCmsPagination mt-4 w-100 flex-c">
                        <%= _cogCmsOffersSection.PagerHtml.Replace("«","First").Replace("‹","Prev").Replace("›","Next").Replace("»", "Last") %>
                    </div>
                    <% End If %>
                    <% Else %>
                    <div class="col-12">
                        <p class="h-100 flex-c text-center text-md-start">Sorry, we do not have any offers
                            available<% If Request.QueryString("filter") <> "" Then %> that match
                            your search category<% End If %>.</p>
                    </div>
                    <% End If %>
                </div>
            </div>
        </div>
</section>
<!-- end: offers with filters -->