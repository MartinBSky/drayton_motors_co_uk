<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        ' Only handle the postback if __EVENTARGUMENT is passed
        If IsPostBack Then
            ' Get the query from the client-side postback
            Dim eventArg As String = Request("__EVENTARGUMENT")
            If Not String.IsNullOrEmpty(eventArg) Then
                LoadCarData(eventArg) ' Load the data based on the query passed from the client
            End If
        End If
    End Sub

    ' Method to load car data dynamically based on the query passed from the client
    Protected Sub LoadCarData(ByVal query As String)
        ' Use the query passed to load the car data accordingly
        Repeater1_Carousel.Hardcodedquery = query
        Repeater1_Carousel.LoadUsedCarData()
    End Sub
</script>