<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<%
  ' Template file used to display new car details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewCars.CogCmsNewCarModel.html '
  ' Example usage: '
%>

<script runat="server">
  ReadOnly _cogCmsNewCarModel As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel()

  <%-- Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

    'Bind make and model values from cog cms to every cog cap input control on the page'
    Version.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Version.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Version.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Version.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel
    
    Fuel.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Fuel.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Fuel.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Fuel.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    Trim.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Trim.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Trim.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Trim.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    Transmission.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Transmission.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Transmission.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Transmission.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    'Bind all the values from cog cms to the cog cap details control'
    CapDetails.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    CapDetails.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    CapDetails.LongVersion = _cogCmsNewCarModel.CapNewCarConfig.LongVersion
    CapDetails.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    CapDetails.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel
  
  End Sub --%>

</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsNewCarModel.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsNewCarModel.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">

  <asp:PlaceHolder runat="server"> 

  <% If String.IsNullOrEmpty(_cogCmsNewCarModel.SeoInformation.CanonicalLink) Then %>
    <COG:SEOCanonical runat="server" />
  <% Else %>
    <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewCarModel.SeoInformation.CanonicalLink + """ />") %>
  <% End If %>

  <!-- Open Graph meta tags -->
  <meta property="og:site_name" content="#sitename#" />
  <meta property="og:type" content="article" />
  <meta property="og:locale" content="en_GB" />
  <% If _cogCmsNewCarModel.IsRangePage Then %>
  <meta property="og:title" content="The new <%=_cogCmsNewCarModel.Title%>" />
  <meta property="og:description" content="The new <%=_cogCmsNewCarModel.Title%>, available at #sitename#. We offer a range of <%=_cogCmsNewCarModel.Title%> deals. Book your test drive today." />
  <% Else %>
  <meta property="og:title" content="<%=_cogCmsNewCarModel.SeoInformation.MetaTitle%>" />
  <meta property="og:description" content="<%=_cogCmsNewCarModel.SeoInformation.MetaDescription%>" />
  <meta property="og:image" content="<%=_cogCmsNewCarModel.ModelForList.ListImage%>" />
  <meta property="og:image:type" content="image/jpeg" />
  <meta property="og:image:alt" content="<%=_cogCmsNewCarModel.Title%>" />
  <% End If %>
  <!-- /Open Graph meta tags -->

  <% If _cogCmsNewCarModel.IsRangePage Then %>
    <!--#include file="/inc/tracking/datalayer/datalayer-new-car-range.aspx" -->
  <% Else %>
    <!--#include file="/inc/tracking/datalayer/datalayer-new-car-details.aspx" -->
  <% End If %>

  <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>

</head>
<body class="page page_new-vehicle-details">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
    <%-- <COG:COGCapDetails_V1 ID="CapDetails" runat="server" /> --%>
    <COG:ParasolPage ID="ParasolPage" runat="server" PageType="NewCarDetail" />
    <asp:literal id="CAPManufacturer" runat="server" visible="false" />
    <asp:literal id="CAPModel" runat="server" visible="false" />
    <asp:literal id="CAPLongModel" runat="server" visible="false" />
    <asp:literal id="CAPVersion" runat="server" visible="false" />
    <asp:literal id="CAPLongVersion" runat="server" visible="false" />
    <asp:literal id="CAPTotalPrice" runat="server" visible="false" />
    <asp:literal id="CustomPrice" runat="server" visible="false" />
    <asp:literal id="CAPGeneralTax" runat="server" visible="false" />
    <asp:literal id="CAPCo2" runat="server" visible="false" />
    <asp:literal id="CAPMPGCombined" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipment" runat="server" visible="false" />
    <asp:literal id="CAPBodyType" runat="server" visible="false" />
    <asp:literal id="CAPTransmission" runat="server" visible="false" />
    <asp:literal id="CAPInsurance1to20" runat="server" visible="false" />
    <asp:literal id="CAPFuelType" runat="server" visible="false" />
    <asp:literal id="CAPGeneralTaxBand" runat="server" visible="false" />
    <asp:literal id="CAPNCAPOverall" runat="server" visible="false" />
    <asp:literal id="CAPCC" runat="server" visible="false" />
    <asp:literal id="CAPEngineBHP" runat="server" visible="false" />
    <asp:literal id="CAPEngineTorqueLBS" runat="server" visible="false" />
    <asp:literal id="CAPTopSpeed" runat="server" visible="false" />
    <asp:literal id="CAP0to62" runat="server" visible="false" />
    <asp:literal id="CAPDriveTrain" runat="server" visible="false" />
    <asp:literal id="CAPDoors" runat="server" visible="false" />
    <asp:literal id="CAPSeats" runat="server" visible="false" />
    <asp:literal id="CAPLengthMM" runat="server" visible="false" />
    <asp:literal id="CAPWidthMM" runat="server" visible="false" />
    <asp:literal id="CAPHeightCMIncRoofRails" runat="server" visible="false" />
    <asp:literal id="CAPWeightKG" runat="server" visible="false" />
    <asp:literal id="CAPFuelTankCapacityLitres" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentDriverConvenience" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentSafety" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentSecurity" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentInteriorFeatures" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentWheels" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentTrim" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentExteriorFeatures" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentTechnical" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentOnTheRoad" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentPacks" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentServiceWarranty" runat="server" visible="false" />
    <asp:literal id="CAPStandardEquipmentService" runat="server" visible="false" />
    <asp:literal id="CustomText" runat="server" visible="false" />
    <asp:literal id="CAPCarID" runat="server" visible="false" />

    <!--#include file="/inc/components/header.aspx" -->

    <% If _cogCmsNewCarModel.IsRangePage Then %>

    <!-- start: range page -->
    <main class="main page__main" id="main">

      <section class="section">

        <div class="container">

          <div class="row">
            <div class="col-12">
              <h1 class="page__title"><%=_cogCmsNewCarModel.Title%></h1>
              <%=_cogCmsNewCarModel.Body %>
            </div>
          </div>

          <div class="row">

            <% For each car In _cogCmsNewCarModel.ModelsWithinRange %>
              <!--#include file="/COGTemplates/COGCMS/NewCarModel.aspx" -->
            <% Next %>

          </div>

        </div>

      </section>

    </main>
    <!-- end: range page -->

    <% End If %>

    <% If _cogCmsNewCarModel.IsRangePage  = False Then %>
    
    <!-- start: model page -->
    <main class="main page__main" id="main">

      <!-- start: container -->
      <div class="container">

        <!-- start: title -->
        <h1 class="heading_title"><%=_cogCmsNewCarModel.Title%></h1>
        <!-- end: title -->

        <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
        <!-- start: subtitle -->
        <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.SubTitle%></h2>
        <!-- end: subtitle -->
        <% End If %>

        <!-- start: price -->
        <p>From £<%=_cogCmsNewCarModel.Price%></p>
        <!-- end: price -->

        <% If _cogCmsNewCarModel.IsComingSoon Then %>
        <!-- start: coming soon -->
        <p><strong>This vehicle is coming soon.</strong></p>
        <!-- end: coming soon -->
        <% End If %>

        <% If _cogCmsNewCarModel.Banners.Any() Then %>
          <!-- start: slider -->
          <div class="slider">
          
            <% For Each banner In _cogCmsNewCarModel.Banners %>
              <div class="slider-item slider__slider-item">
                <!--#include file="/COGTemplates/COGCMS/Banner.aspx" -->
              </div>
            <% Next %>

          </div> 
          <!-- end: slider -->
        <% End If %>

        <% If _cogCmsNewCarModel.MainImage <> "" Then %>
          <!-- start: main image -->
          <figure class="lazyload_fade">
            <img src="<%=_cogCmsNewCarModel.MainImage%>?width=400&amp;quality=1" 
              data-sizes="
                (max-width: 420px) 400px, 
                (max-width: 800px) 760px,
                1100px"
              data-srcset="
                <%=_cogCmsNewCarModel.MainImage%>?width=420 420w,
                <%=_cogCmsNewCarModel.MainImage%>?width=800 800w,
                <%=_cogCmsNewCarModel.MainImage%>?width=1100 1100w"
              data-src="<%=_cogCmsNewCarModel.MainImage%>?width=1100 1100w"
              class="full-width lazyload" 
              alt="<%=_cogCmsNewCarModel.Title%>" 
            >
            <noscript>
              <img src="<%=_cogCmsNewCarModel.MainImage%>?width=1100" alt="<%=_cogCmsNewCarModel.Title%>" width="1100">
            </noscript>
          </figure>
          <!-- end: main image -->
        <% End If %>

        <div class="row">

          <% If not string.IsNullOrEmpty(_cogCmsNewCarModel.ModelForList.MenuImage) Then %>

          <!-- start: menu image -->
          <div class="col-12 col-md-6">

            <figure class="lazyload_fade">
              <img src="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1" data-src="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>" width="400" height="300" class="lazyload model__img" loading="lazy">
              <noscript>
                <img src="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>" width="400" height="300">
              </noscript>
            </figure>

          </div>
          <!-- end: menu image -->

          <% End If %>

          <% If not string.IsNullOrEmpty(_cogCmsNewCarModel.ModelForList.ListImage) Then %>
          
          <!-- start: list image -->
          <div class="col-12 col-md-6">

            <figure class="lazyload_fade">
              <img src="<%=_cogCmsNewCarModel.ModelForList.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1" data-src="<%=_cogCmsNewCarModel.ModelForList.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=_cogCmsNewCarModel.ModelForList.ListImage %>" width="400" height="300" class="lazyload model__img" loading="lazy">
              <noscript>
                <img src="<%=_cogCmsNewCarModel.ModelForList.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=_cogCmsNewCarModel.ModelForList.ListImage %>" width="400" height="300">
              </noscript>
            </figure>

          </div>
          <!-- end: list image -->

          <% End If %>

        </div>

        <!-- start: model body content -->
        <%=_cogCmsNewCarModel.Body%>
        <!-- end: model body content -->

        <!-- start: call to actions -->
        <ul>

          <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
            <li><a href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=New%20Car%20Enquiry" class="btn btn--primary gtm-track--btn_email">Email Enquiry</a></li>
          <% Else %>
            <li><a href="/contact-us/?Make=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=New%20Car%20Enquiry" class="btn btn--primary gtm-track--btn_email">Email Enquiry</a></li>
          <% End If %>

          <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
            <li><a href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Test%20Drive%20Request" class="btn btn--secondary gtm-track--btn_testdrive">Book a test drive</a></li>
          <% Else %>
            <li><a href="/contact-us/?Make=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Test%20Drive%20Request" class="btn btn--secondary gtm-track--btn_testdrive">Book a test drive</a></li>
          <% End If %>

          <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
            <li><a href="/valuation/?Interest=<%=CAPManufacturer.Text.Replace(" ","%20")%>%20<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>" class="btn btn--secondary gtm-track--btn_valuation">Value my car</a></li>
          <% Else %>
            <li><a href="/valuation/?Interest=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>%20<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>" class="btn btn--secondary gtm-track--btn_valuation">Value my car</a></li>
          <% End If %>

          <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
            <li><a href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Finance%20Enquiry" class="btn btn--secondary gtm-track--btn_finance">Finance Enquiry</a></li>
          <% Else %>
            <li><a href="/contact-us/?Make=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Finance%20Enquiry" class="btn btn--secondary gtm-track--btn_finance">Finance Enquiry</a></li>
          <% End If %>

          <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.BrochureUrl) %>
          <!-- start: brochure -->
          <li><a href="<%=_cogCmsNewCarModel.BrochureUrl %>" target="_blank" class="btn btn--primary" title="<%=_cogCmsNewCarModel.Title%> brochure"><span class="icon icon-book2"></span>Download brochure</a></li>
          <!-- end: brochure -->
          <% End If %>

        </ul>
        <!-- end: call to actions -->

        <!-- start: enhanced data -->
        <div class="section enhanced-data">
          <div class="container">
            <div class="row">

              <!-- start: mpg -->
              <div class="col-12 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-road enhanced-data__icon"></span>
                  <h4>MPG</h4>
                  <% If Not String.IsNullOrEmpty(CAPMPGCombined.Text) Then %>
                    <p><%=CAPMPGCombined.Text%> mpg<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataMpg) Then %>
                    <p><%=_cogCmsNewCarModel.DataMpg %> mpg</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: mpg -->

              <!-- start: BHP -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-speed-fast enhanced-data__icon"></span>
                  <h4>Performance (BHP)</h4>
                  <% If Not String.IsNullOrEmpty(CAPEngineBHP.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPEngineBHP.Text%> bhp<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataBhp) Then %>
                    <p><%=_cogCmsNewCarModel.DataBhp%> bhp</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: BHP -->

              <!-- start: Seats -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-user-plus enhanced-data__icon"></span>
                  <h4>Number of seats</h4>
                  <% If Not String.IsNullOrEmpty(CAPSeats.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPSeats.Text%> seats<p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Seats -->

              <!-- start: CO2 -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-leaf enhanced-data__icon"></span>
                  <h4>CO2 (g/km)</h4>
                  <% If Not String.IsNullOrEmpty(CAPCO2.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPCO2.Text%> g/km<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataCarbonEmissions) Then %>
                    <p><%=_cogCmsNewCarModel.DataCarbonEmissions %> g/km</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: CO2 -->

              <!-- start: Insurance group -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-shield-check enhanced-data__icon"></span>
                  <h4>Insurance Group</h4>
                  <% If Not String.IsNullOrEmpty(CAPInsurance1to20.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPInsurance1to20.Text%><p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Insurance group -->

              <!-- start: Engine -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-engine enhanced-data__icon"></span>
                  <h4>Engine</h4>
                  <% If Not String.IsNullOrEmpty(CAPCO2.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPCC.Text %> cc<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataEngineSizeInLitres) Then %>
                    <p><%=_cogCmsNewCarModel.DataEngineSizeInLitres %> Litres</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Engine -->

              <!-- start: Transmission -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-transmission enhanced-data__icon"></span>
                  <h4>Transmission</h4>
                  <% If Not String.IsNullOrEmpty(CAPTransmission.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPTransmission.Text %><p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Transmission -->

              <!-- start: Road Tax -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-traffic-lights enhanced-data__icon"></span>
                  <h4>Road Tax</h4>
                  <% If Not String.IsNullOrEmpty(CAPGeneralTax.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPGeneralTax.Text %><p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataRoadTax) Then %>
                    <p><%=_cogCmsNewCarModel.DataRoadTax %></p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- End: Road Tax -->

              <!-- start: Top Speed -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-speed-fast enhanced-data__icon"></span>
                  <h4>Top Speed</h4>
                  <% If Not String.IsNullOrEmpty(CAPTopSpeed.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPTopSpeed.Text %> mph<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataTopSpeed) Then %>
                    <p><%=_cogCmsNewCarModel.DataTopSpeed %> mph</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Top Speed -->

              <!-- start: Acceleration -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-power enhanced-data__icon"></span>
                  <h4>Acceleration 0-60</h4>
                  <% If Not String.IsNullOrEmpty(CAP0to62.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAP0to62.Text %> seconds<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataAcceleration0to60) Then %>
                    <p><%=_cogCmsNewCarModel.DataAcceleration0to60 %> seconds</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Acceleration -->

              <!-- start: Doors -->
              <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                  <span class="icon icon-door-open2 enhanced-data__icon"></span>
                  <h4>Doors</h4>
                  <% If Not String.IsNullOrEmpty(CAP0to62.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPDoors.Text %> doors<p>
                  <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataDoors) Then %>
                    <p><%=_cogCmsNewCarModel.DataDoors %> doors</p>
                  <% else %>
                    <p>-</p>
                  <% End If %>
                </div>
              </div>
              <!-- end: Doors -->

            </div>
          </div>
        </div>
        <!-- end: enhanced data -->

        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>

        <hr />

        <!-- start: CAP specification -->
        <section>

          <h2>CAP Specification</h2>

          <% If not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>

            <!-- start: Full Spec (CAP) -->
            <% Dim BreakDownList As String() = CAPStandardEquipment.Text.Split(",")	%>
            <ul class="vehicle-spec-list vehicle-spec-list_cap">
              <% For x As Integer = 0 To UBound(BreakDownList)%>
                <li class="vehicle-spec-list__item"><%=BreakDownList(x)%></li>
              <% Next %>
            </ul>
            <!-- end: Full Spec (CAP) -->

          <% End If %>

          <!-- start: spec broken into categories (CAP) -->
          <div class="accordion" id="full-spec-accordion">

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentDriverConvenience.Text) Then %>
              <!-- start: accordion -- convenience (CAP) -->
              <div class="card">
                <div class="card-header" id="headingConvenience">
                  <h5 class="mb-0">
                    <a class="btn btn-link" data-toggle="collapse" href="#fullSpecConvenience" aria-expanded="true" aria-controls="fullSpecConvenience">
                      Driver Convenience
                    </a>
                  </h5>
                </div>
                <div id="fullSpecConvenience" class="collapse show" aria-labelledby="headingConvenience" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListConvenience As String() = CAPStandardEquipmentDriverConvenience.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListConvenience)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListConvenience(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- convenience (CAP) -->
            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentInteriorFeatures.Text) Then %>

              <!-- start: accordion -- interior features (CAP) -->
              <div class="card">
                <div class="card-header" id="headingInteriorFeatures">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecInteriorFeatures" aria-expanded="false" aria-controls="fullSpecInteriorFeatures">
                      Interior Features
                    </a>
                  </h5>
                </div>
                <div id="fullSpecInteriorFeatures" class="collapse" aria-labelledby="headingInteriorFeatures" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListInteriorFeatures As String() = CAPStandardEquipmentInteriorFeatures.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListInteriorFeatures)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListInteriorFeatures(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- interior features (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentExteriorFeatures.Text) Then %>

              <!-- start: accordion -- exterior features (CAP) -->
              <div class="card">
                <div class="card-header" id="headingExteriorFeatures">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecExteriorFeatures" aria-expanded="false" aria-controls="fullSpecExteriorFeatures">
                      Exterior Features
                    </a>
                  </h5>
                </div>
                <div id="fullSpecExteriorFeatures" class="collapse" aria-labelledby="headingExteriorFeatures" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListExteriorFeatures As String() = CAPStandardEquipmentExteriorFeatures.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListExteriorFeatures)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListExteriorFeatures(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- exterior features (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentWheels.Text) Then %>

              <!-- start: accordion -- wheels (CAP) -->
              <div class="card">
                <div class="card-header" id="headingWheels">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecWheels" aria-expanded="false" aria-controls="fullSpecWheels">
                      Wheels
                    </a>
                  </h5>
                </div>
                <div id="fullSpecWheels" class="collapse" aria-labelledby="headingWheels" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListWheels As String() = CAPStandardEquipmentWheels.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListWheels)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListWheels(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- wheels (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentPacks.Text) Then %>

              <!-- start: accordion -- packs (CAP) -->
              <div class="card">
                <div class="card-header" id="headingPacks">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecPacks" aria-expanded="false" aria-controls="fullSpecPacks">
                      Packs
                    </a>
                  </h5>
                </div>
                <div id="fullSpecPacks" class="collapse" aria-labelledby="headingPacks" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListPacks As String() = CAPStandardEquipmentPacks.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListPacks)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListPacks(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- packs (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentTrim.Text) Then %>

              <!-- start: accordion -- trim (CAP) -->
              <div class="card">
                <div class="card-header" id="headingTrim">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecTrim" aria-expanded="false" aria-controls="fullSpecTrim">
                      Trim
                    </a>
                  </h5>
                </div>
                <div id="fullSpecTrim" class="collapse" aria-labelledby="headingTrim" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListTrim As String() = CAPStandardEquipmentTrim.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListTrim)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListTrim(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- trim (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentOnTheRoad.Text) Then %>

              <!-- start: accordion -- on the road (CAP) -->
              <div class="card">
                <div class="card-header" id="headingOnTheRoad">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecOnTheRoad" aria-expanded="false" aria-controls="fullSpecOnTheRoad">
                      On The Road
                    </a>
                  </h5>
                </div>
                <div id="fullSpecOnTheRoad" class="collapse" aria-labelledby="headingOnTheRoad" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListOnTheRoad As String() = CAPStandardEquipmentOnTheRoad.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListOnTheRoad)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListOnTheRoad(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- on the road (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentService.Text) Then %>

              <!-- start: accordion -- service (CAP) -->
              <div class="card">
                <div class="card-header" id="headingService">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecService" aria-expanded="false" aria-controls="fullSpecService">
                      Service
                    </a>
                  </h5>
                </div>
                <div id="fullSpecService" class="collapse" aria-labelledby="headingService" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListService As String() = CAPStandardEquipmentService.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListService)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListService(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- service (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentServiceWarranty.Text) Then %>

              <!-- start: accordion -- service warranty (CAP) -->
              <div class="card">
                <div class="card-header" id="headingServiceWarranty">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecServiceWarranty" aria-expanded="false" aria-controls="fullSpecServiceWarranty">
                      Service Warranty
                    </a>
                  </h5>
                </div>
                <div id="fullSpecServiceWarranty" class="collapse" aria-labelledby="headingServiceWarranty" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListServiceWarranty As String() = CAPStandardEquipmentServiceWarranty.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListServiceWarranty)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListServiceWarranty(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- service warranty (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentSecurity.Text) Then %>

              <!-- start: accordion -- security (CAP) -->
              <div class="card">
                <div class="card-header" id="headingSecurity">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecSecurity" aria-expanded="false" aria-controls="fullSpecSecurity">
                      Security
                    </a>
                  </h5>
                </div>
                <div id="fullSpecSecurity" class="collapse" aria-labelledby="headingSecurity" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListSecurity As String() = CAPStandardEquipmentSecurity.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListSecurity)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListSecurity(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- security (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentSafety.Text) Then %>

              <!-- start: accordion -- safety (CAP) -->
              <div class="card">
                <div class="card-header" id="headingSafety">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecSafety" aria-expanded="false" aria-controls="fullSpecSafety">
                      Safety
                    </a>
                  </h5>
                </div>
                <div id="fullSpecSafety" class="collapse" aria-labelledby="headingSafety" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListSafety As String() = CAPStandardEquipmentSafety.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListSafety)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListSafety(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- safety (CAP) -->

            <% End If %>

            <% If not String.IsNullOrEmpty(CAPStandardEquipmentTechnical.Text) Then %>

              <!-- start: accordion -- technical (CAP) -->
              <div class="card">
                <div class="card-header" id="headingTechnical">
                  <h5 class="mb-0">
                    <a class="btn btn-link collapsed" data-toggle="collapse" href="#fullSpecTechnical" aria-expanded="false" aria-controls="fullSpecTechnical">
                      Technical
                    </a>
                  </h5>
                </div>
                <div id="fullSpecTechnical" class="collapse" aria-labelledby="headingTechnical" data-parent="#full-spec-accordion">
                  <div class="card-body">
                    <% Dim BreakDownListTechnical As String() = CAPStandardEquipmentTechnical.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                      <% For x As Integer = 0 To UBound(BreakDownListTechnical)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListTechnical(x)%></li>
                      <% Next %>
                    </ul>
                  </div>
                </div>
              </div>
              <!-- end: accordion -- technical (CAP) -->

            <% End If %>

          </div>
          <!-- end: spec broken into categories (CAP) -->

        </section>
        <!-- end: CAP specification -->

        <% Else If _cogCmsNewCarModel.Specification.Any() %>

          <hr />

          <!-- start: specification -->
          <section>
            <h2>CMS Specification</h2>

            <ul class="vehicle-spec-list">
              <% For Each specItem In _cogCmsNewCarModel.Specification %>

              <li class="vehicle-spec-list__item">
                <%=specItem%>
              </li>

              <% Next %>
            </ul>
          </section>
          <!-- end: specification -->

        <% End If %>

        <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.VideoUrl) %>

          <hr />

          <!-- start: video -->
          <section>
            <h2>Video</h2>
                    
            <div class="embed-responsive embed-responsive-16by9">
              <iframe data-src="<%=_cogCmsNewCarModel.VideoUrl %>&amp;rel=0&amp;showinfo=0&amp;enablejsapi=1" class="embed-responsive-item lazyload" allow="autoplay; encrypted-media" allowfullscreen="" title="<%=_cogCmsNewCarModel.Title%> video" ></iframe>
            </div>
          </section>
          <!-- end: video -->

        <% End If %>

        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>

          <hr />
          
          <!-- start: version select -->
          <div class="section">
            <div class="version-select" id="version-select">
              <div class="container">
                <div class="row">
                  <div class="col-12">
                    <h3 class="new-vehicle-details__heading">Version</h3>
                    <p class="new-vehicle-details__selected-model">Selected model: <strong><%=CAPManufacturer.Text%> <%=CAPModel.Text%> <%=CAPVersion.Text%></strong> - <span class="price_selected-model">£<%=CAPTotalPrice.Text%></span></p>
                  </div>
                </div>
                <div class="row">
                  <div class="col-12 col-md-6 col-xl-5th">
                    <div class="form-group"> 
                      <cog:cogcapsearchfueldd_v1 id="Fuel" runat="server" topvalue="Fuel" CssClass="form-control" />
                    </div>  
                  </div> 
                  <div class="col-12 col-md-6 col-xl-5th">
                    <div class="form-group">  
                      <cog:cogcapsearchtransmissiondd_v1 id="Transmission" runat="server" topvalue="Transmission" CssClass="form-control" />
                    </div>
                  </div>
                  <div class="col-12 col-md-6 col-xl-5th">
                    <div class="form-group">
                      <cog:cogcapsearchversionshortdd_v1 id="Trim" runat="server" topvalue="Model Variant" CssClass="form-control" />
                    </div>
                  </div>
                  <div class="col-12 col-md-6 col-xl-5th">
                    <div class="form-group">
                      <cog:cogcapsearchversiondd_v1 id="Version" runat="server" topvalue="Version" CssClass="form-control" />
                    </div>
                  </div>
                  <div class="col-12 col-xl-5th">
                    <div class="form-group">
                      <cog:cogcapsearchbutton_v1 id="COGCapSearchButton_V1" runat="server" targetpage="default.aspx" buttontext="Update" CssClass="btn btn--primary full-width" />
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <!-- end: version select -->

        <% End If %>

        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>

          <hr />

          <!-- start: CAP technical details -->
          <h2 class="heading_subtitle">CAP Technical Details</h2>
          
          <table>
            <tr>
              <th>Engine Size</th>
              <td><%=CAPCC.Text %> cc</td>
            </tr>
            <tr>
              <th>Transmission</th>
              <td><%=CAPTransmission.Text %></td>
            </tr>
            <tr>
              <th>BHP</th>
              <td><%=CAPEngineBHP.Text %> bhp</td>
            </tr>
            <tr>
              <th>Torque</th>
              <td><%=CAPEngineTorqueLBS.Text %> lb/ft</td>
            </tr>
            <tr>
              <th>Max Speed</th>
              <td><%=CAPTopSpeed.Text %> mph</td>
            </tr>
            <tr>
              <th>0-60 time</th>
              <td><%=CAP0to62.Text %> seconds</td>
            </tr>
            <tr>
              <th>Drive</th>
              <td><%=CAPDriveTrain.Text %></td>
            </tr>
            <tr>
              <th>Number of Doors</th>
              <td><%=CAPDoors.Text %> doors</td>
            </tr>
            <tr>
              <th>Number of Seats</th>
              <td><%=CAPSeats.Text %> seats</td>
            </tr>
            <tr>
              <th>Length</th>
              <td><%=CAPLengthMM.Text %> mm</td>
            </tr>
            <tr>
              <th>Width</th>
              <td><%=CAPWidthMM.Text %> mm</td>
            </tr>
            <tr>
              <th>Height</th>
              <td><%=CAPHeightCMIncRoofRails.Text %> mm</td>
            </tr>
            <tr>
              <th>Weight</th>
              <td><%=CAPWeightKG.Text %> kg</td>
            </tr>
            <tr>
              <th>Fuel Tank</th>
              <td><%=CAPFuelTankCapacityLitres.Text %> litres</td>
            </tr> 
          </table>
          <!-- end: CAP technical details -->

        <% Else If _cogCmsNewCarModel.TechnicalData.Any() %>

          <hr />

          <!-- start: technical details (COGCMS) -->
          <h2 class="heading_subtitle">CMS Technical Details</h2>
          
          <table>

            <% For Each technicalDataItem In _cogCmsNewCarModel.TechnicalData %>
            <tr>
              <th><%=technicalDataItem.Label%></th>
              <td><%=technicalDataItem.Value%></td>
            </tr>
            <% Next %>
            
          </table>
          <!-- end: technical details (COGCMS) -->

        <% End If %>


        <% If _cogCmsNewCarModel.Gallery.Any() %>

          <hr />

          <!-- start: gallery -->
          <section class="gallery" id="gallery">
            <h2 class="heading_subtitle">Gallery</h2>

            <% For Each galleryImage In _cogCmsNewCarModel.Gallery %>
              <div class="gallery__item">
                <figure class="lazyload_fade">
                  <a data-fancybox="images" href="<%=galleryImage%>?width=1200&amp;scale=both" title="<%=_cogCmsNewCarModel.Title%>">
                    <img src="<%=galleryImage%>?height=992&amp;mode=crop&amp;scale=both&amp;quality=1" 
                    data-sizes="
                      (max-width: 800px) 650px,
                      400px"
                    data-srcset="
                      <%=galleryImage%>?height=650&amp;mode=crop&amp;scale=both 800w,
                      <%=galleryImage%>?height=992&amp;mode=crop&amp;scale=both 400w"
                    data-src="<%=galleryImage%>?height=992&amp;mode=crop&amp;scale=both"
                    class="lazyload" 
                    alt="<%=_cogCmsNewCarModel.Title%>" 
                    />
                    <noscript>
                      <img src="<%=galleryImage%>?height=992&amp;mode=crop&amp;scale=both" alt="<%=_cogCmsNewCarModel.Title%>" width="992" />
                    </noscript>
                  </a>
                </figure>
              </div>
            <% Next %>

          </section>
          <!-- end: gallery -->

        <% End If %>
                    
        <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.Reviews) %>

          <hr />

          <!-- start: reviews -->
          <section>
            <h2 class="heading_subtitle">Reviews</h2>
            <%=_cogCmsNewCarModel.Reviews %>
          </section>
          <!-- end: reviews -->

          <hr />

        <% end if %>

        <!-- start: grid -->
        <%=_cogCmsNewCarModel.Grid %>
        <!-- end: grid -->

        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle1) Then %>

          <hr />

          <!-- start: offer title 1 -->
          <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle1 %></h2>
          <!-- end: offer title 1 -->

        <% End If %>

        <% If _cogCmsNewCarModel.Offers.Any() %>

          <hr />
          
          <!-- start: offer pages (1) -->
          <section>
            <h2 class="heading_subtitle">Offer Pages</h2>
                    
            <div class="row">

              <% For each offer In _cogCmsNewCarModel.Offers %>
                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
              <% Next %>
              
            </div>
          </section>
          <!-- end: offer pages (1) -->

        <% End If %>
   
        <% If _cogCmsNewCarModel.OffersInline.Any() %>   

          <hr />

          <!-- start: inline offers (1) -->
          <section>
            <h2 class="heading_subtitle">Inline offers</h2>
          
            <div class="row">
              
              <% For each offer In _cogCmsNewCarModel.OffersInline %>
                <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
              <% Next %>

            </div>
          </section>
          <!-- end: inline offers (1) -->

        <% End If %>

        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle2) %>

          <hr />

          <!-- start: offer title 2 -->
          <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle2 %></h2>
          <!-- end: offer title 2 -->

        <% End If %>

        <% If _cogCmsNewCarModel.Offers2.Any() %>

          <hr />
          
          <!-- start: offer pages (2) -->
          <section>
                    
            <div class="row">

              <% For each offer In _cogCmsNewCarModel.Offers2 %>
                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
              <% Next %>
              
            </div>
          </section>
          <!-- end: offer pages (2) -->

        <% End If %>

        <% If _cogCmsNewCarModel.OffersInline2.Any() %>   

          <hr />

          <!-- start: inline offers (2) -->
          <section>
            <h2 class="heading_subtitle">Inline offers</h2>
          
            <div class="row">
              
              <% For each offer In _cogCmsNewCarModel.OffersInline2 %>
                <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
              <% Next %>

            </div>
          </section>
          <!-- end: inline offers (2) -->

        <% End If %>

        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle3) Then %>

          <hr />

          <!-- start: offer title 3 -->
          <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle3 %></h2>
          <!-- end: offer title 3 -->

        <% End If %>

        <% If _cogCmsNewCarModel.Offers3.Any() %>

          <hr />
          
          <!-- start: offer pages (3) -->
          <section>
                    
            <div class="row">

              <% For each offer In _cogCmsNewCarModel.Offers3 %>
                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
              <% Next %>
              
            </div>
          </section>
          <!-- end: offer pages (3) -->

        <% End If %>

        <% If _cogCmsNewCarModel.OffersInline3.Any() %>   

          <hr />

          <!-- start: inline offers (3) -->
          <section>
            <h2 class="heading_subtitle">Inline offers</h2>
          
            <div class="row">
              
              <% For each offer In _cogCmsNewCarModel.OffersInline3 %>
                <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
              <% Next %>

            </div>
          </section>
          <!-- end: inline offers (3) -->

        <% End If %>

        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle4) Then %>

          <hr />

          <!-- start: offer title 4 -->
          <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle4 %></h2>
          <!-- end: offer title 4 -->

        <% End If %>

        <% If _cogCmsNewCarModel.Offers4.Any() %>

          <hr />
          
          <!-- start: offer pages (4) -->
          <section>
                    
            <div class="row">

              <% For each offer In _cogCmsNewCarModel.Offers4 %>
                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
              <% Next %>
              
            </div>
          </section>
          <!-- end: offer pages (4) -->

        <% End If %>

        <% If _cogCmsNewCarModel.OffersInline4.Any() %>   

          <hr />

          <!-- start: inline offers (4) -->
          <section>
            <h2 class="heading_subtitle">Inline offers</h2>
          
            <div class="row">
              
              <% For each offer In _cogCmsNewCarModel.OffersInline4 %>
                <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
              <% Next %>

            </div>
          </section>
          <!-- end: inline offers (4) -->

        <% End If %>

        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle5) Then %>

          <hr />

          <!-- start: offer title 5 -->
          <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle5 %></h2>
          <!-- end: offer title 5 -->

        <% End If %>

        <% If _cogCmsNewCarModel.Offers5.Any() %>

          <hr />
          
          <!-- start: offer pages (5) -->
          <section>
                    
            <div class="row">

              <% For each offer In _cogCmsNewCarModel.Offers5 %>
                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
              <% Next %>
              
            </div>
          </section>
          <!-- end: offer pages (5) -->

        <% End If %>

        <% If _cogCmsNewCarModel.OffersInline5.Any() %>   

          <hr />

          <!-- start: inline offers (5) -->
          <section>
            <h2 class="heading_subtitle">Inline offers</h2>
          
            <div class="row">
              
              <% For each offer In _cogCmsNewCarModel.OffersInline5 %>
                <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
              <% Next %>

            </div>
          </section>
          <!-- end: inline offers (5) -->

        <% End If %>

      </div>
      <!-- end: container -->
      
    </main>
    <!-- end: model page -->

    <% End If %>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

  <!--<div style="display: none;">
    <div id="blueskybox"><a href="#"><img src="img/offers/dummy-offer.png" width="940" alt="A Dummy Offer Image"></a></div>
  </div>-->
</body>
</html>
