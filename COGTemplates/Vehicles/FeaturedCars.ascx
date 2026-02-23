<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="RegYear" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:literal ID="COGUsedURL" runat="server" visible="false" />

<asp:Image ID="Images" runat="server" Width="400" Visible="false" />

<div class="carousel__carousel-item carousel-item carousel-item_vehicle">
	<div class="carousel-item__inner">
		<a href="<%=COGUsedURL.Text%>" title="<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> | £<%=Price.Text%>">

			<figure class="lazyload_fade">
				<%
					Dim thumb, quality
					thumb = Images.ImageURL
					quality = Instr(thumb,"&quality")
					If quality Then thumb = Left(thumb,quality-1)   
				%>
				
				<img src="<%=thumb%>&amp;quality=2" data-src="<%=Images.ImageURL%>" width="400" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" class="similar-img lazyload" />
				<noscript>
					<img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#" width="400" />
				</noscript>
			</figure>

			<div class="carousel-item__content">
				<h3><%=RegYear.Text%> <%=Manufacturer.Text%> <%=Model.Text%></h3>
				<p>£<%=Price.Text%></p>
			</div>
		</a>
	</div>
</div>
