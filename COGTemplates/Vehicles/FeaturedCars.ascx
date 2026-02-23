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

<asp:Image ID="Images" runat="server" Width="400" Visible="false" />


<div class="col-12 col-md-6 col-lg-4">
	<article class="featured-vehicle bsk-card bsk-card--img-head">
		<%
			Dim thumb, quality
			thumb = Images.ImageURL
			quality = Instr(thumb,"&quality")
			If quality Then thumb = Left(thumb,quality-1)   
		%>

		<a class="bsk-card__head" href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
			<img src="<%=thumb%>&amp;quality=1" data-src="<%=Images.ImageURL%>" width="400" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" class="lazyload featured-vehicle__image" />
			<noscript>
				<img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" width="400" />
			</noscript>
		</a>

		<div class="featured-vehicle__content">
			<div class="bsk-card__body">
				<h3 class="featured-vehicle__title">
					<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
						<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>
					</a>
				</h3>
				<p class="bsk-card-featured-vehicle__subtitle"><%=RegYear.Text %> (<%=RegPlate.Text %>), <%=Mileage.Text %> miles, <%=FuelType.Text %>, <%=Transmission.Text %></p>
				<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>" class="featured-vehicle__price">
					£<%=Price.Text%>
				</a>
			</div>
		</div>
	</article>
</div>
