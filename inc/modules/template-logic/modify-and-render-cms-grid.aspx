<script runat="server">

Function modifyAndRenderGrid(ByVal cmsGridContent As String, Optional ByVal breakPoint As String = "lg", Optional ByVal usesCookiebot As Boolean = False) As String

    If Not String.IsNullOrEmpty(cmsGridContent) Then

        If usesCookiebot = True Then

            Dim pattern As String = "(<iframe[^>]*?)\bsrc=""([^""]+)"""
            Dim replacementPattern As String = "$1 data-cookieconsent=""statistics"" data-cookieblock-src=""$2"""
            Dim regex As New Regex(pattern, RegexOptions.IgnoreCase)
            Dim editedGrid As String = regex.Replace(cmsGridContent, replacementPattern)
            cmsGridContent = editedGrid

        End If

        Dim breakPointClass As String = "-" & breakPoint & "-"
        cmsGridContent = cmsGridContent.Replace("data-toggle","data-bs-toggle")
        cmsGridContent = cmsGridContent.Replace("data-target","data-bs-target")
        cmsGridContent = cmsGridContent.Replace("<iframe ", "<iframe loading='lazy' ")
        cmsGridContent = cmsGridContent.Replace("-md-", breakPointClass)
        cmsGridContent = cmsGridContent.Replace("<div class=""c""></div>", "")
        cmsGridContent = cmsGridContent.Trim()
        Response.write(String.Format("<bsk-cms-grid><span slot='cms-grid'>{0}</span></bsk-cms-grid>", cmsGridContent))

    End If


End Function

</script>