<% Dim offerCount As Integer = _cogCmsOffersSection.Offers.Count() %>
<!-- hero : START -->
<bsk-page-hero title="<%= _cogCmsOffersSection.Title %>"
    offer-count="<%=offerCount%>">
    <span slot="body-copy-one">
        <%= _cogCmsOffersSection.Body.replace("<p>", "<p class='mb-2'>") %>
    </span>
    <span slot="body-copy-two">
        We have <strong class="text-primary"><%=offerCount%></strong> offers available
        <% If Request.QueryString("filter") <> "" Then %>
        that match your search category
        <% End If %>
    </span>
</bsk-page-hero>
<!-- hero : END -->