<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Service Booking - Thank You")
</script>

<!doctype html>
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
      'pageType': 'Service Booking - Thank You'
    });

    window.bsk = {pageType: 'Service Booking - Thank You'}
  </script>
</head>
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/tracking/datalayer/datalayer-service-thankyou.aspx" -->
    <!--#include file="/inc/components/header.aspx" -->

    <main class="main" id="main">

      <bsk-progress-bar max-step="3" step="3"></bsk-progress-bar>

      <bsk-form-layout>
        <div slot="heading">
          <h1><%=_cogCmsPageFolder.Title%></h1>
          <%
          If Not String.IsNullOrEmpty(_cogCmsPageFolder.Grid) Then
            Response.Write(_cogCmsPageFolder.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
          End If
          %>            
        </div>
        <div slot="form">

          <div class="d-flex gap-3 flex-column mb-4">
            <div>
              <h2 class="h4">Your details</h2>
              <p>
                <strong>First name</strong>: <COG:CustomerContactDataFieldLiteral ID="l1" runat="server" DataField="ContactFirstName"></COG:CustomerContactDataFieldLiteral><br />
                <strong>Last name</strong>: <COG:CustomerContactDataFieldLiteral ID="l2" runat="server" DataField="ContactLastName"></COG:CustomerContactDataFieldLiteral><br />
                <strong>Email address</strong>: <COG:CustomerContactDataFieldLiteral ID="l3" runat="server" DataField="ContactEmailAddress"></COG:CustomerContactDataFieldLiteral><br />
                <strong>Tel</strong>: <COG:CustomerContactDataFieldLiteral ID="l4" runat="server" DataField="ContactTelNumber"></COG:CustomerContactDataFieldLiteral>
              </p> 
            </div>

            <div>
              <h2 class="h4">Vehicle information</h2>
              <p>
                <strong>Registration number</strong>: <COG:CarWebDataFieldLiteral ID="l5" runat="server" DataField="VehicleRegNumber"></COG:CarWebDataFieldLiteral><br />
                <strong>Make &amp; Model</strong>: <COG:CarWebDataFieldLiteral ID="l6" runat="server" DataField="VehicleMake"></COG:CarWebDataFieldLiteral> <COG:CarWebDataFieldLiteral ID="l7" runat="server" DataField="VehicleModel"></COG:CarWebDataFieldLiteral><br />
                <strong>Year</strong>: <COG:CarWebDataFieldLiteral ID="l8" runat="server" DataField="VehicleYear"></COG:CarWebDataFieldLiteral><br />
                <strong>Date of 1st registration</strong>: <COG:CarWebDataFieldLiteral ID="l9" runat="server" DataField="VehicleDateFirstRegistered" ></COG:CarWebDataFieldLiteral><br />
                <strong>Engine &amp; fuel type</strong>: <COG:CarWebDataFieldLiteral ID="l10" runat="server" DataField="VehicleEngineCapacity"></COG:CarWebDataFieldLiteral>, <COG:CarWebDataFieldLiteral ID="l11" runat="server" DataField="VehicleFuelType"></COG:CarWebDataFieldLiteral><br />
                <strong>Mileage</strong>: <COG:ServiceBookingDataFieldLiteral ID="l12" runat="server" DataField="VehicleMileage"></COG:ServiceBookingDataFieldLiteral>
              </p>
            </div>

            <div>
              <h2 class="h4">Booking information</h2>
              <p>
                <strong>Location</strong>: <COG:CustomerContactDataFieldLiteral ID="l13" runat="server" DataField="DealerName"></COG:CustomerContactDataFieldLiteral><br />
                <strong>Preferred date</strong>: <COG:ServiceBookingDataFieldLiteral ID="l14" runat="server" DataField="PreferredServiceDate"></COG:ServiceBookingDataFieldLiteral><br />
                <strong>Preferred time</strong>: <COG:ServiceBookingDataFieldLiteral ID="l15" runat="server" DataField="PreferredServiceTime"></COG:ServiceBookingDataFieldLiteral>
              </p>
            </div>

            <div>
              <h2 class="h4">Service options</h2>
              <p>
                <COG:ServiceBookingDataFieldLiteral ID="l16" runat="server" DataField="SelectedOptions"></COG:ServiceBookingDataFieldLiteral>
              </p>
            </div>

            <div>
              <h2 class="h4">Additional information</h2>
              <p>
                <COG:ServiceBookingDataFieldLiteral ID="l17" runat="server" DataField="AdditionalInformation"></COG:ServiceBookingDataFieldLiteral>
              </p>
            </div><!-- Col End -->

          </div><!-- Row End -->
          <a href="/" class="btn btn-primary">Back to homepage</a>

        </div>
      </bsk-form-service-booking>

      <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/foot/foot.aspx" -->
</body>
</html>
