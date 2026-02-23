<asp:literal id="COGUsedURL" runat="server" Visible="false" />
<asp:Literal id="Manufacturer" runat="server" Visible="false" />
<asp:Literal id="Model" runat="server" Visible="false" />
<asp:Literal id="Version" runat="server" Visible="false" />
<asp:Literal id="Price" runat="server" Visible="false" />

<div class="shortlist-record">
	<a href="<%=COGUsedURL.Text%>" title="<%=Manufacturer.Text%> <%=Model.Text%>" class="gtm-track--repeater_image">
    	<asp:Image runat="server" ID="Images" Width="80" AlternateText="View This vehicle" />
    </a>
	<p class="shortlist-title">
		<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%><br>
        <strong>Only &pound;<%=Price.Text%></strong>
    </p>
	<p class="shortlist-view"><a href="<%=COGUsedURL.Text%>">View Vehicle</a></p>
    <p class="shortlist-delete"><asp:LinkButton ID="RemoveCarFromGarage" runat="server">Delete</asp:LinkButton></p>
</div>