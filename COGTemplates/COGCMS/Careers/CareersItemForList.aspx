<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Careers.CogCmsCareerForList.html '
  ' Example usage: '
%>
<!-- start: news item -->
<article class="position-relative mb-3">
    <div class="card">
        <%     if not string.IsNullOrEmpty(vacancy.ListImage) %>
        <img src="<%=vacancy.ListImage %>?width=525&height=295&mode=crop&scale=both"
            alt="<%=vacancy.ListTitle %>"
            class="img-fluid" />
        <% end if %>
        <div class="card-body border-bottom-0 mb-0 pb-1">
            <h3 class="card-title"><%=vacancy.ListTitle%></h3>
            <% if Not String.IsNullOrEmpty(vacancy.Synopsis) Then %>
            <p class="card-text lh-lg"><%=vacancy.Synopsis %></p>
            <% end if %>
        </div>
        <ul class="list-unstyled p-3 flex-c-col align-items-start gap-2">
            <li class=""><span class="fw-semi">Salary:</span> £<%=vacancy.Salary %></li>
            <li class=""><span class="fw-semi">Reference Number:</span> <%=vacancy.ReferenceNumber %></li>
            <li class=""><span class="fw-semi">Department:</span> <%=vacancy.Department %></li>
            <li class=""><span class="fw-semi">Location:</span> <%=vacancy.Location %></li>
        </ul>
        <a href="<%=vacancy.Url %>"
            class="stretched-link"></a>
    </div>
</article>