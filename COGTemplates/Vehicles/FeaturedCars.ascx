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

<div class="carousel__carousel-item carousel-item">
	<div class="featured-vehicle card">

		<%
			Dim thumb, quality
			thumb = Images.ImageURL
			quality = Instr(thumb,"&quality")
			If quality Then thumb = Left(thumb,quality-1)   
		%>

		<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
		
			<img src="<%=thumb%>&amp;quality=1" data-src="<%=Images.ImageURL%>" width="400" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" class="featured-vehicle__image lazyload card-img-top" />
			<noscript>
				<img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" width="400" />
			</noscript>

		</a>

		<div class="featured-vehicle__content">
			<div class="card-body">
				<h3 class="card-title featured-vehicle__title">
					<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">
						<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>
					</a>
				</h3>
				<p class="card-subtitle mb-2 text-muted featured-vehicle__subtitle"><%=RegYear.Text %> (<%=RegPlate.Text %>), <%=Mileage.Text %> miles, <%=FuelType.Text %>, <%=Transmission.Text %></p>
			</div>
			<div class="card-footer">
				<a href="<%=COGUsedURL.Text%>" title="View <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>" class="featured-vehicle__price">
					£<%=Price.Text%>
				</a>
			</div>
		</div>

	</div>
</div>
