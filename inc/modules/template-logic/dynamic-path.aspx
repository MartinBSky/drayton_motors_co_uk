<script runat="server">
    Function dynamicPath(ByVal franchise As String, ByVal relPath As String) As String
        Dim combinedPath As String = String.Format("/{0}/{1}", franchise, relPath).replace("//", "/")
        combinedPath = combinedPath.replace("//", "/")
        return combinedPath
    End Function
</script>