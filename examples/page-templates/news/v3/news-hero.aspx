<% Dim newsCount As Integer = _cogCmsNewsSection.NewsItems.Count() %>
<!-- hero : START -->
<bsk-page-hero title="<%= _cogCmsNewsSection.Title %>"
    offer-count="<%=newsCount%>">
    <span slot="body-copy-one">
        <%= _cogCmsNewsSection.Body.replace("<p>", "<p class='mb-2'>") %>
    </span>
    <span slot="body-copy-two">
        <p class="mt-3">Showing <strong><%=newsCount%></strong> news articles</p>
    </span>
</bsk-page-hero>
<!-- hero : END -->