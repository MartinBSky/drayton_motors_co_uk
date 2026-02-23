<asp:Literal ID="Stock_ID" runat="server" visible="false" />
<asp:Literal ID="DealerID" runat="server" visible="false" />
<asp:Literal ID="DiscountPrice" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:Literal ID="Saving" runat="server" visible="false" />
<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Colour" runat="server" visible="false" />
<asp:Literal ID="Mileage" runat="server" visible="false" />
<asp:Literal ID="FuelType" runat="server" visible="false" />
<asp:Literal ID="RegYear" runat="server" visible="false" />
<asp:Literal ID="RegNumber" runat="server" visible="false" />
<asp:Literal ID="RegPlate" runat="server" visible="false" />
<asp:Literal ID="Transmission" runat="server" visible="false" />
<asp:Literal ID="BodyType" runat="server" visible="false" />
<asp:Literal ID="Doors" runat="server" visible="false" />
<asp:Literal ID="Seats" runat="server" visible="false" />
<asp:Literal ID="COGUsedURL" runat="server" visible="false" />
<asp:Literal ID="Options" runat="server" visible="false" />

<asp:Literal ID="MPG" runat="server" visible="false" />
<asp:Literal ID="TaxCost" runat="server" visible="false" />
<asp:Literal ID="CO2" runat="server" visible="false" />

<asp:Literal runat="server" ID="IsReserved" Visible="false"/>
<asp:Literal runat="server" ID="IsExDemoCar" Visible="false"/>
<asp:Literal runat="server" ID="ManagersSpecial" Visible="false"/>
<asp:Literal runat="server" ID="FranchiseApproved" Visible="false"/>
<asp:Literal runat="server" ID="IsVan" Visible="false"/>
<asp:Literal runat="server" ID="VAT" Visible="false"/>
<asp:Literal runat="server" ID="VideoURL" Visible="false"/>
<asp:Literal runat="server" ID="LowestRegularPayment" Visible="False" />

<asp:Image ID="Images" runat="server" Width="400" Visible="false" />

<!--#include file="/inc/modules/petite/shortlist-plus/props-object.aspx" -->
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->

<div class="col-12 col-md-6 col-lg-4">
	<article class="card card_theme_default featured-car">
		<%
			Dim thumb, quality
			thumb = Images.ImageURL
			quality = Instr(thumb,"&quality")
			If quality Then thumb = Left(thumb,quality-1)
		%>

		<a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
			<img src="<%=thumb%>&amp;quality=1" data-src="<%=Images.ImageURL%>" width="400" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" class="lazyload card-img-top" />
			<noscript>
				<img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" width="400" />
			</noscript>
		</a>
	
		<div class="card-body text-center">
			<h3 class="card-title fs-4"><%=Manufacturer.Text%> <%=Model.Text%></h3>
			<p class="card-subtitle fw-bold"><%=Version.Text%></p>
			<hr>
			<p class="card-text mb-0 d-flex justify-content-between">
				<span><%=FuelType.Text %></span>
				<span><%=Mileage.Text %> miles</span>
				<span><%=Transmission.Text %></span>
			</p>
			<hr class="mt-2">
			<p class="d-flex justify-content-around">
				<span class="fw-bold">£<%=Price.Text%></span>
				<span class="fw-bold">£<%=LowestRegularPayment.Text%>pm</span>
			</p>
			<div v-scope="LocalHeart({data : <%= PropObj %>, childClass : 'text-danger'})" class="d-none"></div>
			<a href="<%=COGUsedURL.Text%>" class="btn btn-primary w-100" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
				View Details
			</a>
		</div>
	</article>
</div>


