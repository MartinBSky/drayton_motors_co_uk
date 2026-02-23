<asp:Literal ID="NewsItems_ID" runat="server" visible="false"/>	
<asp:Literal ID="Title" runat="server" visible="false" />
<asp:Literal ID="Description" runat="server" visible="false" />
<%
  Dim urlTitle As String = Title.Text.ToLower()
  urlTitle = Regex.Replace(urlTitle, "[^a-z0-9\s-]", "")
  urlTitle = Regex.Replace(urlTitle, "\s+", " ").Trim()
  urlTitle = urlTitle.Substring(0, If(urlTitle.Length <= 45, urlTitle.Length, 45)).Trim()
  urlTitle = Regex.Replace(urlTitle, "\s", "-")
%>
<article class="news col-12">
	<asp:Image ID="Image" runat="server" Width="100" Visible="false" />
	<img src="<%=Image.ImageURL%>" width="100" alt="<%=Title.Text%>" />
    <h2><%=Title.Text%></h2>		
    <p><%=Description.Text%></p>
	<a href="/news/<%=urlTitle%>/<%= NewsItems_ID.Text.Replace(",","")%>/newsdetail.aspx" class="btn btn--primary">Read More</a>
</article>
