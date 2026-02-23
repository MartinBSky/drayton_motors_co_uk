<%
  Dim urlTitle As String = Title.Text.ToLower()
  urlTitle = Regex.Replace(urlTitle, "[^a-z0-9\s-]", "")
  urlTitle = Regex.Replace(urlTitle, "\s+", " ").Trim()
  urlTitle = urlTitle.Substring(0, If(urlTitle.Length <= 45, urlTitle.Length, 45)).Trim()
  urlTitle = Regex.Replace(urlTitle, "\s", "-")
%>
<article class="job col-12">
    <h2>
        <asp:Literal ID="Title"
            runat="server" />
    </h2>
    <p><strong>Location:
            <asp:Literal ID="Location"
                runat="server" />
        </strong></p>
    <p>
        <asp:Literal ID="Description"
            runat="server" />
    </p>
    <a class="btn btn-primary"
        href="/job/<%=urlTitle%>/<asp:Literal ID="
        Jobs_ID"
        runat="server" />/careersdetail.aspx">Read More</a>
</article>