<% If _cogCmsPageFolder.SubPages.Any() Then %>
    <section class="section bg-light py-5 py-xl-7">
    <div class="container">
        <div class="row justify-content-center">
        <% For Each pageModel In _cogCmsPageFolder.SubPages %>
            <!--#include file="/COGTemplates/COGCMS/PageModelForList.aspx" -->
        <% Next %>
        </div>
    </div>
    </section>
<% End If %>