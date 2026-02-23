<script runat="server">
    Function returnKeyValuePairStringified(Arg) As String

    Dim Str As String = ""
    For Each Pair In Arg
        Str = Str & "{""" & Pair.Label & """:""" & Pair.Value & """},"
    Next
    Str = Str.Substring(0, Str.Length - 1)
    return "[" & Str.replace("""", "`") & "]"

    End Function
</script>
