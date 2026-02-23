<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:literal ID="COGUsedURL" runat="server" visible="false" />
<div class="similar-cars">
  <a href="<%=COGUsedURL.Text%>" class="gtm-track--repeater_image">
    <asp:Image ID="Images" runat="server" Width="200" class="similar-img" AlternateText="#sitename# Used Car" />
  </a>
  <h3 class="similar-title"><%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%></h3>
  <p class="similar-price">&pound;<%=Price.Text%></p>
  <p class="btn btn--primary"><a href="<%=COGUsedURL.Text%>">View this vehicle</a></p>
</div>