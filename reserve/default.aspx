<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Reserve")
</script>

<!DOCTYPE html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive" />
  <meta name="robots" content="index,follow,noodp,noydir" />
  <meta charset="utf-8" />
  <asp:PlaceHolder runat="server">
    <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
    <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
    <% End If  %>
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

</head>
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <COG:COGShowData_V1 ID="COGShowData_V11" runat="server" PageType="UsedCarPage" UseViewCount="true" ShowWebzation="False"/>
    <asp:Literal runat="server" ID="Stock_ID" visible="false" />
    <asp:Literal runat="server" ID="RegNumber" visible="false" />
    <asp:Literal runat="server" ID="RegYear" visible="false" />
    <asp:Literal runat="server" ID="Manufacturer" visible="false" />
    <asp:Literal runat="server" ID="Model" visible="false" />
    <asp:Literal runat="server" ID="Version" visible="false" />
    <asp:Literal runat="server" ID="Doors" visible="false" />
    <asp:Literal runat="server" ID="BodyType" visible="false" />
    <asp:Literal runat="server" ID="DiscountPrice" visible="false" />
    <asp:Literal runat="server" ID="Price" visible="false" />
    <asp:Literal runat="server" ID="DealerID" visible="false" />
    <asp:Literal runat="server" ID="Colour" visible="false" />
    <asp:Literal runat="server" ID="Mileage" visible="false" />
    <asp:Literal runat="server" ID="FuelType" visible="false" />
    <asp:Literal runat="server" ID="Transmission" visible="false" />
    <asp:Literal runat="server" ID="Options" visible="false" />
    <asp:Literal runat="server" ID="DealershipName" visible="false" />
    <asp:Literal runat="server" ID="MPG" visible="false" />
    <asp:Literal runat="server" ID="CO2" visible="false" />
    <asp:Literal runat="server" ID="TaxCost" visible="false" />
    
    <%
      'Use Literal IDs or Querystring to set properties e.g. COGPaypalPayment.ItemNumber= Request("Stock_ID") or  ReserveCarPayment.ItemNumber = Stock_ID.Text'
      ReserveCarPayment.BusinessPaypalAccount = "#enteremailhere#"
      ReserveCarPayment.ButtonText = " "
      ReserveCarPayment.CSSClass = "PaypalButton"
      ReserveCarPayment.ItemNumber = Stock_ID.Text
      ReserveCarPayment.ItemName = Manufacturer.Text & " " & Model.Text & " " & Version.Text & " " & RegNumber.Text 'Join strings
      ReserveCarPayment.ReturnURL = "/reserve/thank-you/?item_number=" & Stock_ID.Text
      ReserveCarPayment.CancelReturnURL = Request.Url.ToString 'Gets the current page URL just in case you want to return back to this page on cancel payment
      ReserveCarPayment.OpenInPopup = False 'Setting this to false will allow to browse to Paypal in the current window else it will open paypal in new popup window
    
      Dim decDeposit As Decimal = 0
      If IsNumeric(Price.Text) Then
        'Get 10% of car price for example
        decDeposit = Price.Text / 200 
      Else
        'Use default Deposit Value
        decDeposit=200 ' Default Deposit
      End If
        
      'Set the variable, you could set it static all e.g.  ReserveCarPayment.Amount = 200
      ReserveCarPayment.Amount = 200
      ReserveCarPayment.LoadForm() 'Force Dynamic values into control
    %>
        
    <!--#include file="/inc/components/header.aspx" -->

    <main class="main" id="main">
        
      <div class="container">
        <div class="row">
          <div class="col">
            <h1>Reserve this <%=RegYear.Text%> <%=Manufacturer.Text%> <%=Model.Text%> for £???</h1>
            <h2>Only &pound;<%=Price.Text%> (this will be deducted from the vehicle total)</h2>
          </div><!-- Col End -->
        </div><!-- Row End -->
        <div class="row">
          <div class="col-12 col-md-6">
            <asp:Image ID="Images" runat="server" AlternateText="Used Cars" Width="800" class="responsive" />
          </div><!-- Col End -->
          <div class="col-12 col-md-6">
            <table class="table">
              <tbody>
                <tr>
                <th>Color</th>
                <td><%=Colour.Text%></td>
                </tr>
                <tr>
                <th>Registration</th>
                <td><%=RegNumber.Text%></td>
                </tr>
                <tr>
                <th>Mileage</th>
                <td><%=Mileage.Text%></td>
                </tr>
                <tr>
                <th>Year of Reg</th>
                <td><%=RegYear.Text%></td>
                </tr>
                <tr>
                <th>Bodystyle</th>
                <td><%=BodyType.Text%></td>
                </tr>
                <tr>
                <th>Transmission</th>
                <td><%=Transmission.Text%></td>
                </tr>
                <tr>
                <th>Fuel</th>
                <td><%=FuelType.Text%></td>
                </tr>
                <tr>
                <th>MPG</th>
                <td><%=MPG.Text%></td>
                </tr>
                <tr>
                <th>CO2</th>
                <td><%=CO2.Text%> g/km</td>
                </tr>
                <tr>
                <th>Tax</th>
                <td>&pound;<%=TaxCost.Text%></td>
                </tr>
              </tbody>
            </table>
          </div><!-- Col End -->
          <div class="col-12">
            <h2>Reserve online</h2>
            <COG:COGPaypalPayment ID="ReserveCarPayment" runat="server"/>
            <p>Reserve this vehicle using Paypal - PayPal is a safer, faster, more secure way to pay online - your financial details are never shared. PayPal remembers everything for you, safeguarding your bank, credit or debit card details.</p>
            <p>Once your payment has been processed w'll contact you via e-mail to obtain full details and instructions to complete the order. You may prefer to call us (using the telephone number from the website) and finalise the order and delivery details. Please note that vehicles can only be held for 72 hours pending order confirmation, otherwise will become available for sale to another buyer.</p>
          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->
<!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->
        
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>