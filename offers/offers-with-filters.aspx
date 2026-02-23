<!-- start: offers with filters -->
<section class="section">
  <div class="container-xxl mb-5">
    <div class="row">
      <div class="col-12 col-md-4 col-lg-3 mb-3">
        <div class="card">
          <div class="card-header">
            <h2 class="card-title h5">Filter Offers</h2>
          </div>
          <div class="card-body">
            <%
              Dim filterOptions As String() = {"Option 1", "Option 2", "Option 3", "Nice"}
              Session("filterOptions") = filterOptions
            %>
            <!--#include file="/inc/modules/offers/filter-offers.aspx" -->
            <% Session.Remove("filterOptions") %>
          </div>
        </div>
      </div>
      <div class="col-12 col-md-8 col-lg-9">
        <div class="row <%= If(Not _cogCmsOffersSection.Offers.Any(), "h-100", "")%>">
          <% If _cogCmsOffersSection.Offers.Any() Then %>
          <% For each offer In _cogCmsOffersSection.Offers %>
          <div class="col-12 col-md-6 col-lg-4 mb-4">
            <bsk-offer-card img-src="<%=offer.ListImage %>" title="<%=offer.ListTitle %>" offer-url="<%=offer.Url %>"
              offer-text="<%=offer.Synopsis %>" offer-price="£<%=FormatNumber(offer.Price) %>" button-text="View Offer">
            </bsk-offer-card>
          </div>
          <% Next %>
          <% Else %>
          <div class="col-12">
            <p class="h-100 flex-c text-center text-md-start">Sorry, we do not have any offers available<% If Request.QueryString("filter") <> "" Then %> that match
              your search category<% End If %>.</p>
          </div>
          <% End If %>
        </div>
      </div>
    </div>
</section>
<!-- end: offers with filters -->