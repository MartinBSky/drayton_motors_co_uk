<asp:Literal ID="DealershipName" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress3" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<asp:Literal ID="Distance" runat="server" visible="false" />
<asp:Literal ID="Latitude" runat="server" visible="false" />
<asp:Literal ID="Longitude" runat="server" visible="false" />
<asp:Literal ID="DealershipManufacturers" runat="server" visible="false" />
<asp:Literal ID="GenericHTML1" runat="server" visible="false" />
<asp:Literal ID="GenericHTML2" runat="server" visible="false" />
<asp:Literal ID="GenericHTML3" runat="server" visible="false" />
<asp:Literal ID="GenericHTML4" runat="server" visible="false" />
<asp:Literal ID="GenericHTML5" runat="server" visible="false" />

<%
  ' Sanitise Dealer Name for URL '
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName

  'Round Distance to one decimal place'
  Dim miles As Double = Distance.Text
  miles = Math.Round(miles,1)
%>
<% Dim hf As New CogHelperFunctions %>


<script bsk-data-response="list" type="application/json">
{
    "name": <%= hf.ToJson(DealershipName.Text) %>,
    "address1": <%= hf.ToJson(DealershipAddress1.Text) %>,
    "address2": <%= hf.ToJson(DealershipAddress2.Text) %>,
    "address3": <%= hf.ToJson(DealershipAddress3.Text) %>,
    "town": <%= hf.ToJson(DealershipTown.Text) %>,
    "postcode": <%= hf.ToJson(DealershipPostcode.Text) %>,
    "phone": <%= hf.ToJson(DealershipPhone.Text) %>,
    "id": <%= hf.ToJson(Dealerships_ID.Text) %>,
    "distance": <%= hf.ToJson(miles) %>,
    "latitude": <%= hf.ToJson(Latitude.Text) %>,
    "longitude": <%= hf.ToJson(Longitude.Text) %>,
    "manufacturers": <%= hf.ToJson(DealershipManufacturers.Text) %>,
    "urlName": <%= hf.ToJson(urlName) %>,
    "genericHTML1": <%= hf.ToJson(GenericHTML1.Text) %>,
    "genericHTML2": <%= hf.ToJson(GenericHTML2.Text) %>,
    "genericHTML3": <%= hf.ToJson(GenericHTML3.Text) %>,
    "genericHTML4": <%= hf.ToJson(GenericHTML4.Text) %>
}
</script>

