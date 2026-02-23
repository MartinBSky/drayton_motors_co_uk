<script runat="server">
    Function modifyAndRenderGrid(ByVal cmsGridContent As String, Optional ByVal breakPoint As String = "lg") As String

        If Not String.IsNullOrEmpty(cmsGridContent) Then
            Dim breakPointClass As String = "-" & breakPoint & "-"
            cmsGridContent = cmsGridContent.Replace("data-toggle","data-bs-toggle")
            cmsGridContent = cmsGridContent.Replace("data-target","data-bs-target")
            cmsGridContent = cmsGridContent.Replace("-md-", breakPointClass)
            cmsGridContent = cmsGridContent.Replace("<div class=""c""></div>", "")
            cmsGridContent = cmsGridContent.Trim()
            Response.write(String.Format("<bsk-cms-grid><span slot='cms-grid'>{0}</span></bsk-cms-grid>", cmsGridContent))
        End If


    End Function
</script>