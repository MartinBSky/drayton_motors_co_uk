<!-- beautify ignore:start -->
<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:literal ID="COGUsedURL" runat="server" visible="false" />
<!-- beautify ignore:end -->
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<div class="widget">
    <h4>Your last viewed car</h4>
    <asp:Image ID="Images"
        runat="server"
        Width="125"
        class="lastViewedThumb"
        AlternateText="#sitename# Used Car" />
    <p><%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %><br>
        <strong>&pound;<%=Price.Text %></strong>
    </p>
    <p><a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>"
            class="btn btn-primary"
            role="button">View this vehicle</a></p>
</div>