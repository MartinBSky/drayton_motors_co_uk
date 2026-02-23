<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%@ Import Namespace="COG" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Reserve - Thank You")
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

  <script>
    window.dataLayer.push({
      'pageType': 'Reserve - Thank you' 
    });

    window.bsk = {pageType: 'Reserve - Thank you'}
  </script>
</head>
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <% If IsNumeric(Request("item_number")) Then

      Dim ReserveVehicleForHours = 24
      Dim hf As New CogHelperFunctions

      'Update IsReserved in Database for the Vehicle Using Stock_ID'
      Dim COGDB As New COGCarDataBase
      Dim COGWO As New COGCarWhereObject
      COGWO.Stock_ID = "=" & Request("item_number")
      COGWO.DealerID = "IN(" & hf.COGGetDealerIDs() & ")"

      Dim car As COGCarObject = COGDB.COGCarSearch(Nothing, COGWO, Nothing, Nothing, 0, False, 0, False, False).Cars.First
      car.IsReserved = 1

      COGDB.COGUpdateCarObject(car)

      Dim strEmailBody As New StringBuilder

      With strEmailBody
        .Append("<td width=""230"" valign=""top"">A customer has reserved the following car: </td>")
        .Append("<td width=""280"" valign=""top"">http://boilerplatedev.dev.cogplatform.co.uk/used-car-details.aspx?Stock_ID=" & Request("item_number") & "</td>")
      End With

      Dim db As New COGWebsiteDataBase
      Dim SO As New COGWebsiteSelectObject
      SO.WebsiteEmailCustomerSubject = True
      SO.WebsiteEmailDealershipSubject = True
      SO.WebsiteEmailFromAddress = True
      SO.WebsiteEmail = True

      Dim WO As New COGWebsiteWhereObject
      WO.WebSites_ID = "IN (" & hf.COGGetWebsiteID & ")"

      Dim results As COGWebsiteResults = db.COGWebsiteSearch(SO, WO, Nothing, Nothing, 0, False, 0, False, False)
      Dim WebDetails As COGWebsiteObject = results.Websites.First

      'Dim ClientAddress As String() = {txtEmail.Text}
      Dim FromAddress As String = "stock@blueskyinteractive.co.uk"   'WebDetails.WebsiteEmailFromAddress

      hf.COGSendEmail(FromAddress, WebDetails.WebsiteEmail.Split(";"), "Car Reserved", strEmailBody.ToString)

    End If %>
    
    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main" id="main">
    
    	<div class="container">
        <div class="row">
          <div class="col-12">
            <h1>Thank you</h1>
            <p>Thank you for your online deposit which secures the vehicle. One of our team members will be in touch with you as soon as possible.</p>
            <ul>
              <li>Return to the <a href="/">homepage</a></li>
            </ul>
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
