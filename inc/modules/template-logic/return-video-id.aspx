<script runat="server">
    Function extractVideoId(ByVal videoLink As String) As String
        Dim videoId As String = ""
        Dim heroVideoAsUri = new Uri(videoLink)
        Dim queryString = heroVideoAsUri.Query
        Dim queryDictionary = HttpUtility.ParseQueryString(queryString)
        videoId = queryDictionary.Item("v")
        return videoId
    End Function
</script>