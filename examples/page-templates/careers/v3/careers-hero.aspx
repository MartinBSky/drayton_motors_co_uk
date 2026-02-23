<% Dim vacanciesCount As Integer = _cogCmsCareersSection.CareerItems.Count() %>
<!-- hero : START -->
<bsk-page-hero title="<%= _cogCmsPageFolder.Title %>"
    offer-count="<%=vacanciesCount%>">
    <span slot="body-copy-one">
        <p>this body copy cannot be cms generated via the careers module yet</p>
    </span>
    <span slot="body-copy-two">
        <p class="mt-3">Showing <strong><%=vacanciesCount%></strong> vacancies</p>
    </span>
</bsk-page-hero>
<!-- hero : END -->