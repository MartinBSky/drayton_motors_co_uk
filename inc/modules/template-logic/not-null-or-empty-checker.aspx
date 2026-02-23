<script runat="server">
    Function ifNotNull(Arg) As String

        If Not String.IsNullOrEmpty(Arg) Then
            return Arg
        End If

    End Function
</script>
