<asp:Literal ID="DealershipName" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress3" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<asp:Literal ID="Distance" runat="server" visible="false" />
<asp:Literal ID="Latitude" runat="server" visible="false" />
<asp:Literal ID="Longitude" runat="server" visible="false" />
<asp:Literal ID="DealershipManufacturers" runat="server" visible="false" />

<%
  ' Sanitise Dealer Name for URL '
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName

  'Round Distance to one decimal place'
  Dim miles As Double = Distance.Text
  miles = Math.Round(miles,1)
%>

<!--#include file="/inc/tracking/schema/dealership.aspx" -->

<div class="col-12 col-md-6 col-lg-3 mb-4 find-us__location">
  <div class="card card-dealer h-100 bg-light shadow-sm">
    <div class="card-body">
    	<% If Request("COGPostCode") <> "" Or Request("COGLat") <> "" Then %>
		  <span class="distance bg-secondary text-white rounded-3 py-2 px-3 mb-3 d-block text-center"><%=miles%> miles from you</span>
		  <% end if %>
      <a class="card-title" data-mh="title" href="/locations/<%= Dealerships_ID.Text %>/<%= urlName %>/">
        <strong><%= DealershipName.Text %></strong><br>
      </a>
      <address class="card-text" data-mh="address">
        
        <%= DealershipAddress1.Text %>,<br>
        <% If Not DealershipAddress2.Text = "" Then %>
        <%= DealershipAddress2.Text %>,<br>
        <% End If %>
        <% If Not DealershipAddress3.Text = "" Then %>
        <%= DealershipAddress3.Text %>,<br>
        <% End If %>
        <% If Not DealershipTown.Text = "" Then %>
        <%= DealershipTown.Text %>,<br>
        <% End If %>
        <%= DealershipPostcode.Text %><br>
      </address>
      <a href="tel:<%= DealershipPhone.Text.Replace(" ", "") %>" class="btn btn-outline-dark mb-3 gtm-track--tel gtm-track--tel_<%= Dealerships_ID.Text %>"><%= DealershipPhone.Text %></a>
      <a href="/locations/<%= Dealerships_ID.Text %>/<%= urlName %>/" class="btn btn-primary gtm-track--loc gtm-track--loc_<%= Dealerships_ID.Text %>">Location Details</a>
    </div>
  </div>
</div>
