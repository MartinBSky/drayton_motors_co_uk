<asp:literal id="COGUsedURL" runat="server" Visible="false" />
<asp:Literal id="Manufacturer" runat="server" Visible="false" />
<asp:Literal id="Model" runat="server" Visible="false" />
<asp:Literal id="Version" runat="server" Visible="false" />
<asp:Literal id="Price" runat="server" Visible="false" />

<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->

<div class="col-12 col-md-6 col-lg-4 col-xl-3">
	<div class="card featured-car">
		<a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>" title="<%=Manufacturer.Text%> <%=Model.Text%>" class="gtm-track--repeater_image">
			<asp:Image CssClass="card-image-top" runat="server" ID="Images" AlternateText="View This vehicle" />
		</a>
		<div class="card-body">
			<a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>">
				<h4 class="shortlist-title h5">
					<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%><br>
				</h4>
			</a>
			<strong class="text-primary">&pound;<%=Price.Text%></strong>
		</div>
		<div class="card-body">
			<a class="card-link" href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>">View Vehicle</a>
			<asp:LinkButton 
				CssClass="card-link"
				ID="RemoveCarFromGarage"
				runat="server"
			>Delete</asp:LinkButton>
		</div>
	</div>
</div>