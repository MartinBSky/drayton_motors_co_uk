<%
Dim excludedTags As String() = If(Session("siteFranchises") IsNot Nothing, DirectCast(Session("siteFranchises"), String()), New String() {})
Dim allTags = _cogCmsOffersSectionTags.
    SelectMany(Function(offer) offer.TagsAsString.Split(","c)).
    Select(Function(t) t.Trim()).
    Where(Function(t) Not excludedTags.Any(Function(ex) String.Equals(t, ex, StringComparison.OrdinalIgnoreCase))).
    Distinct()
Dim allTagsJoined As String = String.Join(",", allTags)

Dim filteredOffers As IEnumerable(Of CogCmsOfferForList) = GetFilteredOffers()
%>
<style>
    .card-body #offers-category {
        width: 100% !important;
        margin-top: 1rem;
    }
</style>
<section class="section bg-light section-py-2">
    <div class="container-xxl mb-5">
        <div class="row">
            <div class="col-12 col-md-4 col-lg-3 mb-3 position-relative">
                <div class="card position-sticky top-0">
                    <div class="card-header">
                        <h2 class="mb-0">Filters</h2>
                    </div>
                    <div class="card-body">
                        <bsk-list-page-filters is="aside"
                            filters="<%= allTagsJoined %>"
                            franchise="${data.global.franchise}">
                        </bsk-list-page-filters>
                    </div>
                </div>
            </div>
            <div class="col-12 col-md-8 col-lg-9">
                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 position-relative <%= If(Not _cogCmsOffersSectionTags.Any(), "h-100", "")%>">
                    <% If filteredOffers.Any() Then %>
                    <% For Each offer In filteredOffers %>
                    <bsk-offer-card img-src="<%= offer.ListImage %>?imgeng=/w_300/h_200/m_cropbox/"
                        title="<%= offer.ListTitle %>"
                        offer-url="<%= offer.Url %>"
                        offer-text="<%= offer.Synopsis %>"
                        offer-price="£<%= FormatNumber(offer.Price) %>"
                        button-text="View Offer"
                        offer-tags="<%= offer.TagsAsString %>"
                        class="pb-4">
                    </bsk-offer-card>
                    <% Next %>
                    <% If Not String.IsNullOrEmpty(_cogCmsOffersSection.PagerHtml) Then %>
                    <div class="CogCmsPagination mt-4 w-100 flex-c">
                        <%= _cogCmsOffersSection.PagerHtml.Replace("«","First").Replace("‹","Prev").Replace("›","Next").Replace("»", "Last") %>
                    </div>
                    <% End If %>
                    <% Else %>
                    <div class="col-12 py-5">
                        <p class="h-100 flex-c text-center fw-bold position-absolute top-0 left-0 col-12 bg-white py-6 px-3"
                            style="width: calc(100% - 1.5rem);">Sorry, we do not have any offers
                            available<% If Request.QueryString("filter") <> "" Then %> that match
                            this category<% End If %>.</p>
                    </div>
                    <% End If %>
                </div>
            </div>
        </div>
</section>
<!-- end: offers with filters -->