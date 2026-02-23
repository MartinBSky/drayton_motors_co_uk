<script runat="server">
    ReadOnly _cogCmsSpotlights As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(270331)
</script>

<% If _cogCmsSpotlights.Any() Then %>
    <div class="spotlight-wrapper">
        <% Dim i As Integer = 0 %>
        <% For Each spotlight In _cogCmsSpotlights %>
            <% i += 1 %>
        <% Next %>
        <span class="spotlight__count count-<%=i%>"></span>
    
        <% For Each spotlight In _cogCmsSpotlights %>
            <!--#include file="/COGTemplates/COGCMS/SpotLight.aspx" -->
        <% Next %>
    </div>

<% End If %>