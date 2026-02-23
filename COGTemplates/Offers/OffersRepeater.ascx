<!-- beautify ignore:start -->
<asp:Literal ID="Offer_ID" runat="server" visible="false" />
<asp:Literal ID="Title" runat="server" visible="false" />
<asp:Literal ID="Description" runat="server" visible="false" />
<!-- beautify ignore:end -->
<%
  Dim urlTitle As String = Title.Text.ToLower()
  urlTitle = Regex.Replace(urlTitle, "[^a-z0-9\s-]", "")
  urlTitle = Regex.Replace(urlTitle, "\s+", " ").Trim()
  urlTitle = urlTitle.Substring(0, If(urlTitle.Length <= 45, urlTitle.Length, 45)).Trim()
  urlTitle = Regex.Replace(urlTitle, "\s", "-")
%>
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<article class="col-12">
    <asp:Image ID="Image"
        runat="server"
        Width="250"
        Visible="false" />
    <img src="<%=Image.ImageURL%>"
        width="250"
        alt="<%=Title.Text%>" />
    <h3><%=Title.Text%></h3>
    <p><small><%= Description.Text %></small></p>
    <p><a class="btn btn-primary"
            href="<%=Replace( "/" & Session("Brand"),"//","/")%>/offers/<%=urlTitle%>/<%= Offer_ID.Text.Replace(",","")%>/offerdetail.aspx">View Offer Details</a></p>
</article>