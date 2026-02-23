Function prepareGrid(ByVal cmsGridContent As String, Optional ByVal wrapWithBSK As Boolean = True, Optional ByVal breakPoint As String = "lg", Optional ByVal usesCookiebot As Boolean = False) As String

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

        If wrapWithBSK = True Then

        cmsGridContent = String.Format("<bsk-cms-grid><span slot='cms-grid'>{0}</span></bsk-cms-grid>", cmsGridContent.Trim())

        Else

        cmsGridContent = cmsGridContent.Trim()

        End If

        return HttpUtility.HtmlEncode( cmsGridContent )

    End If

End Function

