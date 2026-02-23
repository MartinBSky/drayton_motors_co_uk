<% Session("Dealerships") = New Dictionary(Of String, Dictionary(Of String, String))%>
<script runat="server">
  Function eachDealerPropertyAsHtml(ByVal PropertyAsArg As String, Optional ByVal tagName As String = "div", Optional ByVal tagClass As String = "") As String
      Dim output As String = ""
      For Each key In Session("Dealerships").Keys
          Dim Dealership = Session("Dealerships")(key)
          If String.IsNullOrEmpty(tagClass) Then
              output += String.Format("<{0}>{1}</{0}>", tagName, Dealership(PropertyAsArg))
          Else
              output += String.Format("<{0} class='{1}'>{2}</{0}>", tagName, tagClass, Dealership(PropertyAsArg))
          End If
      Next
      Return output
  End Function
</script>
<COG:COGDealerRepeater_V1 ID="DealerSessionObject" runat="server" Template="/COGTemplates/Dealer/DealerSessionObject.ascx" />