<%
    Dim currentPath = Request.Url.AbsolutePath.Replace("default.aspx","")

    If currentPath.Contains("details.aspx") Or currentPath.Contains("detail.aspx") Or currentPath.Contains("page.aspx")  Then
        currentPath = Request.RawUrl

        Dim query As Integer = currentPath.IndexOf("?")
        If query > -1 Then
            currentPath = currentPath.Substring(0, query)
        End If
    End If

    Dim baseIdPrefix = "seo_"
    Dim currentId = baseIdPrefix + currentPath
    Dim wildcard = "/*"

    Dim _cogCmsSeoPanel As CogCmsPanelItem = CmsPanelService.GetPanel(currentId)

    If String.IsNullOrEmpty(_cogCmsSeoPanel.Grid) Then
        If currentPath.Contains(Session("Brand")) And Session("Brand") <> "" Then
            currentPath = currentPath.Replace(Session("Brand") + "/", "")
        End If

        Dim wildcardId = baseIdPrefix + wildcard + currentPath

        _cogCmsSeoPanel = CmsPanelService.GetPanel(wildcardId)
    End If
%>

<% If Not String.IsNullOrEmpty(_cogCmsSeoPanel.Grid) Then %>
    <section class="section py-5">
        <% modifyAndRenderGrid(_cogCmsSeoPanel.Grid) %>
    </section>
<% End If %>