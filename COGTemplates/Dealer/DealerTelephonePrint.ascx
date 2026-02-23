<!-- beautify ignore:start -->
<asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<asp:Literal ID="DealershipName" runat="server" visible="false" />
<!-- beautify ignore:end -->
<%
  ' Sanitise Dealer Name for URL'
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName
%>
<a href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>"
    class="gtm-track--dealer gtm-track--tel_<%=Dealerships_ID.Text%>"><%=DealershipPhone.Text %></a>