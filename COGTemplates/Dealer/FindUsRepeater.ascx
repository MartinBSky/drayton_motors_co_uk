<asp:Literal ID="DealershipName" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress3" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<asp:Literal ID="Latitude" runat="server" visible="false" />
<asp:Literal ID="Longitude" runat="server" visible="false" />

<%
  ' Sanitise Dealer Name for URL '
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName
%>

<!--#include file="/inc/tracking/schema/dealership.aspx" -->

<li class="find-us__location bsk-card bsk-card--img-head col-12 col-md-6 col-lg-4">
	<a class="bsk-card__head" href="/locations/<%= Dealerships_ID.Text %>/<%= urlName %>/">
	  <img src="/img/find-us/dealership/<%= Dealerships_ID.Text %>.jpg" alt="<%= DealershipName.Text %>" />
	</a>
  <div class="bsk-card__body">
    <a href="/locations/<%= Dealerships_ID.Text %>/<%= urlName %>/">
      <strong><%= DealershipName.Text %></strong><br>
    </a>
    <address>
      <%= DealershipName.Text %>,
      <%= DealershipAddress1.Text %>, 
      <% If Not DealershipAddress2.Text = "" Then %>
        <%= DealershipAddress2.Text %>, 
      <% End If %>
      <% If Not DealershipAddress3.Text = "" Then %>
        <%= DealershipAddress3.Text %>, 
      <% End If %>
      <%= DealershipTown.Text %>, 
      <%= DealershipPostcode.Text %><br>
    </address>
    Tel: <strong><a href="tel:<%= DealershipPhone.Text.Replace(" ", "") %>" class="gtm-track--tel gtm-track--tel_<%= Dealerships_ID.Text %>"><%= DealershipPhone.Text %></a></strong>
  </div>
</li>

