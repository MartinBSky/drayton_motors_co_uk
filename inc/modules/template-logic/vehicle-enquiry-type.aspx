<%
Dim vehicleTypeRequest = ""
If Request.Url.AbsolutePath.Contains("new-bike") Then 
    vehicleTypeRequest = "New%20Bike%20Enquiry"
ElseIf Request.Url.AbsolutePath.Contains("new-car") Then
    vehicleTypeRequest = "New%20Car%20nquiry"
ElseIf Request.Url.AbsolutePath.Contains("new-van") Then
    vehicleTypeRequest = "New%20Van%20Enquiry"
ElseIf Request.Url.AbsolutePath.Contains("new-truck") Then
    vehicleTypeRequest = "New%20Truck%20Enquiry"
End If
%>