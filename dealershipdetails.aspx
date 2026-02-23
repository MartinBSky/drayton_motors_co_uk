<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGDealerDetailsLoader.vb" Inherits="COGDealerDetailsLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <title></title>
</head>
<form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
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


  <div id="jsonData">
    {
      "name": "<%=DealershipName.Text %>",
      "address1": "<%=DealershipAddress1.Text %>",
      "address2": "<%=DealershipAddress2.Text %>",
      "address3": "<%=DealershipAddress3.Text %>",
      "town": "<%=DealershipTown.Text %>",
      "postcode": "<%=DealershipPostcode.Text %>",
      "phone": "<%=DealershipPhone.Text %>",
      "id": "<%=Dealerships_ID.Text %>",
      "latitude": "<%=Latitude.Text %>",
      "longitude": "<%=Longitude.Text %>",
      "manufacturers": "<%=DealershipManufacturers.Text %>",
      "genericHTML1": "<%=GenericHTML1.Text %>",
      "genericHTML2": "<%=GenericHTML2.Text %>",
      "genericHTML3": "<%=GenericHTML3.Text %>",
      "genericHTML4": "<%=GenericHTML4.Text %>"
  }
  </div>


  </form>
</html>