<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="RegYear" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:Literal ID="Mileage" runat="server" visible="false" />
<asp:Literal ID="FuelType" runat="server" visible="false" />
<asp:Literal ID="Transmission" runat="server" visible="false" />
<asp:Literal ID="RegPlate" runat="server" visible="false" />
<asp:literal ID="COGUsedURL" runat="server" visible="false" />
<asp:Literal ID="Colour" runat="server" visible="false" />
<asp:Literal ID="Stock_ID" runat="server" visible="false" />

<asp:Image ID="Images" runat="server" Width="400" Visible="false" />

<!--#include file="/inc/modules/petite/shortlist-plus/props-object.aspx" -->
<div class="col-12 col-md-6 col-lg-4">
	<article class="card card_theme_default">
		<%
			Dim thumb, quality
			thumb = Images.ImageURL
			quality = Instr(thumb,"&quality")
			If quality Then thumb = Left(thumb,quality-1)
		%>

		<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
			<img src="<%=thumb%>&amp;quality=1" data-src="<%=Images.ImageURL%>" width="400" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" class="lazyload card-img-top" />
			<noscript>
				<img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" width="400" />
			</noscript>
		</a>

		<div class="card-body">
			<h3 class="card-title">
				<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
					<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>
				</a>
			</h3>
			<div v-scope="LocalHeart({data : <%= PropObj %>, childClass : 'text-danger'})"></div>
			<p class="card-text"><%=RegYear.Text %> (<%=RegPlate.Text %>), <%=Mileage.Text %> miles, <%=FuelType.Text %>, <%=Transmission.Text %></p>
			<a href="<%=COGUsedURL.Text%>" class="btn btn-primary" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
				£<%=Price.Text%>
			</a>
		</div>
	</article>
</div>
