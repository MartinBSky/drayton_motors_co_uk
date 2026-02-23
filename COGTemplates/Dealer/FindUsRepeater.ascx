﻿
<asp:Literal ID="DealershipName"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress1"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress2"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress3"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipTown"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipPostcode"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipPhone"
    runat="server"
    visible="false" />
<asp:Literal ID="Dealerships_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="Distance"
    runat="server"
    visible="false" />
<asp:Literal ID="Latitude"
    runat="server"
    visible="false" />
<asp:Literal ID="Longitude"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipManufacturers"
    runat="server"
    visible="false" />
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
<bsk-dealership-card is="btn-link"
    img-src="https://cogcms.co.uk/media/1wndsy2t/dealership-fallback.jpg"
    title="<%= DealershipName.Text %>"
    dealership-url="/locations/<%= Dealerships_ID.Text %>/<%= urlName %>/"
    dealership-id="<%= Dealerships_ID.Text %>"
    class="col mb-4">
    <!--#include file="/inc/tracking/schema/dealership.aspx" -->
    <% If Request("COGPostCode") <> "" Or Request("COGLat") <> "" Then %>
    <span class="rounded-3"
        slot="distance">
        <%= miles %> miles from you
    </span>
    <% End If %>
    <address class="card-text"
        data-mh="address"
        slot="address">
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
</bsk-dealership-card>