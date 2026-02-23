
<asp:Literal ID="DealershipName"
    runat="server"
    visible="false" />
<asp:Literal ID="Dealerships_ID"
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
%>
<a href="/find-us/<%=urlName%>/<%=Dealerships_ID.Text%>/DealershipDetails.aspx"
    class="gtm-track--btn_location"><%=DealershipName.Text%></a>