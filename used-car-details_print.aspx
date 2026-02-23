<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<!DOCTYPE html
    PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "https://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="https://www.w3.org/1999/xhtml">

<head id="Head1"
    runat="server">
    <title>Print vehicle details</title>
    <meta http-equiv="Content-Type"
        content="text/html; charset=iso-8859-1">
    <style type="text/css"
        media="print">
        @page {
            size: auto;
            /* auto is the initial value */
            margin: 0mm;
            /* this affects the margin in the printer settings */
        }
    </style>
    <link href="/css/print.css"
        rel="stylesheet">
</head>

<body v-cloak>
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:COGShowData_V1 ID="COGShowData_V11"
            runat="server"
            PageType="UsedCarPage"
            ShowCodeweaver="True" />
        <asp:Literal runat="server"
            ID="VAT"
            visible="false" />
        <asp:Literal runat="server"
            ID="Stock_ID"
            Visible="False" />
        <COG:WebsiteInfoLiteral runat="server"
            ID="Website_Name"
            DataField="WebsiteName"
            visible="false" />
        <COG:WebsiteInfoLiteral runat="server"
            ID="Website_Url"
            DataField="WebsiteURL"
            visible="false" />
        <div id="main">
            <div id="printable-content">
                <div id="header">
                    <!--QR Code-->
                    <%
			Dim srcQR as String
			srcQR = Website_Url.Text  & "/used-car-details.aspx?Stock_ID=" & Stock_ID.Text & "&qr=true"
			%>
                    <img alt="QR Code"
                        id="qrcode"
                        src="http://chart.apis.google.com/chart?cht=qr&chs=100x100&chl=<%= Server.UrlEncode(srcQR)%>">
                    <!--QR Code End-->
                    <%
			DealerTelephone.DealerID = DealerID.Text
			DealerTelephone.LoadData()
			%>
                    <h2 class="telephone-top"> <img src="/assets/img/print/phone.png"
                            height="22"
                            width="22"
                            alt="Fuel" />
                        <COG:COGDealerRepeater_V1 ID="DealerTelephone"
                            runat="server"
                            template="/COGTemplates/Dealer/DealerTelephone.ascx" />
                    </h2>
                    <span class="logo"><img src="/assets/img/print/logo.png"
                            border="0"
                            alt="<%=Website_Name.Text %>" /></span>
                    <div class="clear"></div>
                </div>
                <div class="widget filled-in margin-bottom-10">
                    <h1 class="title">
                        <asp:Literal runat="server"
                            ID="Manufacturer" />
                        <asp:Literal runat="server"
                            ID="Model" />
                        <%  If Version.Text = "~" Then Version.Visible = False %>
                        <asp:Literal runat="server"
                            ID="Version" />
                    </h1>
                    <p class="sub-title">
                        <%  If BodyType.Text = "~" Then BodyType.Visible = False %>
                        <asp:Literal runat="server"
                            ID="BodyType" />
                        -
                        <asp:Literal runat="server"
                            ID="RegYear" /> (
                        <asp:Literal runat="server"
                            ID="RegPlate" />)
                    </p>
                </div>
                <div class="vehicle-image">
                    <asp:Image ID="Images"
                        runat="server"
                        Width="515" />
                </div>
                <div class="vehicle-thumbs">
                    <asp:Image ID="Images_2"
                        runat="server"
                        Width="168" />
                    <asp:Image ID="Images_3"
                        runat="server"
                        Width="169" />
                    <asp:Image ID="Images_4"
                        runat="server"
                        Width="169" />
                </div>
                <div class="clear"></div>
                <div class="widget filled-in margin-top-10">
                    <table class="key-info">
                        <tr>
                            <td>&pound;
                                <asp:Literal runat="server"
                                    ID="Price" /><% If VAT.text <> "~" then%> +VAT<% End If %>
                            </td>
                            <td>
                                <asp:Literal runat="server"
                                    ID="Mileage" /> miles
                            </td>
                            <td>
                                <asp:Literal runat="server"
                                    ID="RegNumber" />
                            </td>
                        </tr>
                    </table>
                </div>
                <ul class="key-spec">
                    <li>
                        <img src="/assets/img/print/colour.png"
                            height="57"
                            width="56"
                            alt="Colour" />
                        <p>Colour</p><br>
                        <h6>
                            <asp:Literal runat="server"
                                ID="Colour" />
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/transmission.png"
                            height="57"
                            width="56"
                            alt="Transmission" />
                        <p>Transmission</p><br>
                        <h6>
                            <asp:Literal runat="server"
                                ID="Transmission" />
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/fuel.png"
                            height="57"
                            width="56"
                            alt="Fuel" />
                        <p>Fuel Type</p><br>
                        <h6>
                            <asp:Literal runat="server"
                                ID="FuelType" />
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/body.png"
                            height="57"
                            width="56"
                            alt="insurance" />
                        <p>Body Type</p><br>
                        <h6>
                            <asp:Literal runat="server"
                                ID="BodyType_2" />
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/doors.png"
                            height="57"
                            width="56"
                            alt="Doors" />
                        <p>Doors</p><br>
                        <h6>
                            <asp:Literal runat="server"
                                ID="Doors" />
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/engine.png"
                            height="57"
                            width="56"
                            alt="Engine Size" />
                        <p>Engine Size</p><br>
                        <h6>
                            <asp:Literal ID="EngineSize"
                                runat="server" /> cc
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/mpg.png"
                            height="57"
                            width="56"
                            alt="MPG" />
                        <p>MPG</p><br>
                        <h6>
                            <asp:Literal ID="MPG"
                                runat="server" />
                        </h6>
                    </li>
                    <li>
                        <img src="/assets/img/print/insurance.png"
                            height="57"
                            width="56"
                            alt="insurance" />
                        <p>Road Tax</p><br>
                        <h6>&pound;
                            <asp:Literal runat="server"
                                ID="TaxCost" />
                        </h6>
                    </li>
                </ul>
                <div class="clear"></div>
                <hr>
                <%
			'Splits options list into two (for columns)'
			Dim BreakDownList As String() = Options.Text.Split({", "}, StringSplitOptions.RemoveEmptyEntries)
			%>
                <ul class="full-spec">
                    <% For x As Integer = 0 To UBound(BreakDownList) %>
                    <% If x = 24 Then %>
                    <% Exit For %>
                    <% End If %>
                    <li><%=BreakDownList(x)%></li>
                    <% Next %>
                </ul>
                <asp:Literal ID="Options"
                    runat="server"
                    Visible="false" />
                <div class="clear"></div>
                <% If Notes.text <> "~" %>
                <p class="notes"><strong>ADDITIONAL INFO:
                        <asp:Literal ID="Notes"
                            runat="server" />
                    </strong></p>
                <% End If %>
                <asp:Literal ID="DealerID"
                    runat="server"
                    Visible="false" />
                <div class="clear"></div>
                <div class="widget filled-in margin-top-30">
                    <%
				DealerInfoBottom.DealerID = DealerID.Text
				DealerInfoBottom.LoadData()
				%>
                    <%
				DealerTelephoneBottom.DealerID = DealerID.Text
				DealerTelephoneBottom.LoadData()
				%>
                    <strong>
                        <COG:COGDealerRepeater_V1 ID="DealerInfoBottom"
                            runat="server"
                            template="/COGTemplates/Dealer/PrintDealerLocation.ascx" />
                        - <%=Website_Url.Text %> -
                        Tel:
                        <COG:COGDealerRepeater_V1 ID="DealerTelephoneBottom"
                            runat="server"
                            template="/COGTemplates/Dealer/DealerTelephone.ascx" />
                    </strong>
                </div>
                <p class="small-print"><%=Website_Name.Text %> makes every effort to ensure that the information contained on the Website ("the Information") is accurate and complete. However, errors and omissions may occur from time to time and we are not able to guarantee the accuracy of the Information. Therefore, we cannot be held liable for any reliance which you place on the Information. <%=Website_Name.Text %> does not give any warranties in respect of the Website or the Information or the goods and services available via the Website and makes no representations as the fitness for a particular purpose of any goods or services available via the Website."</p>
            </div>
        </div>
    </form>
</body>

</html>