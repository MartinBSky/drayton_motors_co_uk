<%
Dim dynamicSashText As String = ""
If IsReserved.Text = "True" Then dynamicSashText = "Reserved"
If IsSold.Text = "True" Then dynamicSashText = "Sold"
If IsExDemoCar.Text = "True" Then dynamicSashText = "Ex-demo"
If ManagersSpecial.Text = "True" Then dynamicSashText = "Managers Special"


If Not String.Equals(DiscountPrice.Text, "~", StringComparison.Ordinal) Then dynamicSashText = "Reduced"
' or (also ignores blanks/whitespace)


%>