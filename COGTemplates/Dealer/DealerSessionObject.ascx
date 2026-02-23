<asp:Literal ID="DealerID" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<asp:Literal ID="DealershipName" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress3" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="DealershipManufacturers" runat="server" visible="false" />
<asp:Literal ID="Latitude" runat="server" visible="false" />
<asp:Literal ID="Longitude" runat="server" visible="false" />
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
%>

<%
'COGDynamic Number'
COGDynamicNumber.DealerID = Dealerships_ID.Text
COGDynamicNumber.LoadData()
%>

<COG:COGDynamicNumber ID="COGDynamicNumber" runat="server" Visible="false" />

<%
    Dim TempDict As New Dictionary(Of String, String)

    TempDict.Add("DealerID", Dealerships_ID.Text)
    TempDict.Add("Dealerships_ID", Dealerships_ID.Text)
    TempDict.Add("DealershipName", DealershipName.Text)
    TempDict.Add("DealershipAddress1", DealershipAddress1.Text)
    TempDict.Add("DealershipAddress2", DealershipAddress2.Text)
    TempDict.Add("DealershipAddress3", DealershipAddress3.Text)
    TempDict.Add("DealershipTown", DealershipTown.Text)
    TempDict.Add("DealershipPostcode", DealershipPostcode.Text)
    TempDict.Add("DealershipPhone", DealershipPhone.Text)
    TempDict.Add("DealershipManufacturers", DealershipManufacturers.Text)
    TempDict.Add("Latitude", Latitude.Text)
    TempDict.Add("Longitude", Longitude.Text)
    TempDict.Add("GenericHTML1", GenericHTML1.Text)
    TempDict.Add("GenericHTML2", GenericHTML2.Text)
    TempDict.Add("GenericHTML3", GenericHTML3.Text)
    TempDict.Add("GenericHTML4", GenericHTML4.Text)
    TempDict.Add("GenericHTML5", GenericHTML5.Text)

    Session("Dealerships").Add(Dealerships_ID.Text, TempDict)
%>

<script runat="server">


</script>


