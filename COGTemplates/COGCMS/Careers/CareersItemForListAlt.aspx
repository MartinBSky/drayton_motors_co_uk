<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Careers.CogCmsCareerForList.html '
  ' Example usage: '
%>
<!-- start: news item -->
<article class="position-relative mb-3">
    <div class="card">
        <%     if not string.IsNullOrEmpty(vacancy.ListImage) %>
        <!-- <img src="<%=vacancy.ListImage %>?width=525&height=295&mode=crop&scale=both" alt="<%=vacancy.ListTitle %>" class="img-fluid" /> -->
        <% end if %>
        <div class="card-body border-bottom-0 my-2 pb-1">
            <h3 class="h4 card-title d-flex align-items-center gap-2">
                <span class="title-icon bg-success rounded-2"><i class="fs-6 fa-solid fa-id-badge text-white"></i></span>
                <%=vacancy.ListTitle%>
            </h3>
        </div>
        <ul class="list-unstyled px-3 flex-c-col align-items-start gap-2 mb-0">
            <li class=""><span class="fw-semi"><span class="d-inline-block"
                        style="width: 1.25rem;"><i class="text-secondary fa-solid fa-circle-sterling"></i></span> Salary:</span> £<%=vacancy.Salary %></li>
            <li class=""><span class="fw-semi"><span class="d-inline-block"
                        style="width: 1.25rem;"><i class="text-secondary fa-regular fa-bookmark"></i></span> Reference Number:</span> <%=vacancy.ReferenceNumber %></li>
            <li class=""><span class="fw-semi"><span class="d-inline-block"
                        style="width: 1.25rem;"><i class="text-secondary fa-regular fa-sitemap"></i></span> Department:</span> <%=vacancy.Department %></li>
            <li class=""><span class="fw-semi"><span class="d-inline-block"
                        style="width: 1.25rem;"><i class="text-secondary fa-regular fa-map-pin"></i></span> Location:</span> <%=vacancy.Location %></li>
        </ul>
        <div class="card-body border-bottom-0 mb-0 pt-3">
            <% if Not String.IsNullOrEmpty(vacancy.Synopsis) Then %>
            <p class="card-text lh-lg small"><%=vacancy.Synopsis %></p>
            <% end if %>
        </div>
        <a href="<%=vacancy.Url %>"
            class="stretched-link"></a>
    </div>
</article>