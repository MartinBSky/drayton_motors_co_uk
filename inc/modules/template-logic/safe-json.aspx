<script runat="server">

    Dim hf As New CogHelperFunctions

    Function safeJSON(ByVal str As String) As String

        return hf.ToJson(str.Replace("""", "&quot;"))

    End Function

</script>