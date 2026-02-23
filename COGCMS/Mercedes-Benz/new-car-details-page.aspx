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

  <meta property="og:site_name" content="<%=Website_Name.Text%>" />
  <meta property="og:type" content="article" />
  <meta property="og:locale" content="en_GB" />
  <% If _cogCmsNewCarModel.IsRangePage Then %>
  <meta property="og:title" content="The new <%=_cogCmsNewCarModel.Title%>" />
  <meta property="og:description" content="The new <%=_cogCmsNewCarModel.Title%>, available at <%=Website_Name.Text%>. We offer a range of <%=_cogCmsNewCarModel.Title%> deals. Book your test drive today." />
  <% Else %>
  <meta property="og:title" content="<%=_cogCmsNewCarModel.SeoInformation.MetaTitle%>" />
  <meta property="og:description" content="<%=_cogCmsNewCarModel.SeoInformation.MetaDescription%>" />
  <meta property="og:image" content="<%=_cogCmsNewCarModel.ModelForList.ListImage%>" />
  <meta property="og:image:type" content="image/jpeg" />
  <meta property="og:image:alt" content="<%=_cogCmsNewCarModel.Title%>" />
  <% End If %>

  <% If _cogCmsNewCarModel.IsRangePage Then %>
    <!--#include file="/inc/tracking/datalayer/datalayer-new-car-range.aspx" -->
  <% Else %>
    <!--#include file="/inc/tracking/datalayer/datalayer-new-car-details.aspx" -->
  <% End If %>

  <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>

</head>
<body class="page">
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
      <main class="main mb-5" id="main">
        <section class="container">
          <!-- <div class="container"> -->
            <h1><%=_cogCmsNewCarModel.Title%></h1>
            <%=_cogCmsNewCarModel.Body %>
          <!-- </div> -->
          <div class="row">
            <% For each car In _cogCmsNewCarModel.ModelsWithinRange %>
              <!--#include file="/COGTemplates/COGCMS/NewCarModel.aspx" -->
            <% Next %>
          </div>
        </section>
      </main>
    <% End If %>

    <% If Not _cogCmsNewCarModel.IsRangePage Then %>

      <main class="main mb-5" id="main">
        <div class="container">

          <% If _cogCmsNewCarModel.IsComingSoon Then %>
            <div class="alert alert-primary">
              This vehicle is coming soon.
            </div>
          <% End If %>

          <div class="card text-white ts-dark mb-2">
            <% If _cogCmsNewCarModel.MainImage <> "" Then %>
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
                  class="lazyload card-img" 
                  alt="<%=_cogCmsNewCarModel.Title%>" 
                >
                <noscript>
                  <img src="<%=_cogCmsNewCarModel.MainImage%>?width=1100" alt="<%=_cogCmsNewCarModel.Title%>" class="card-img" width="1100">
                </noscript>
              </figure>
            <% End If %>
          
            <div class="card-img-overlay d-none d-md-flex flex-column justify-content-end">
              <h1 class="card-title"><%=_cogCmsNewCarModel.Title%></h1>
              <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
                <h2 class="card-text"><%=_cogCmsNewCarModel.SubTitle%></h2>
              <% End If %>
              <p class="fw-bold">From £<%=_cogCmsNewCarModel.Price%></p>
              <% If _cogCmsNewCarModel.IsComingSoon Then %>
              <% End If %>
            </div>
          </div>

          <div class="d-md-none">
            <h1><%=_cogCmsNewCarModel.Title%></h1>
            <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
              <h2><%=_cogCmsNewCarModel.SubTitle%></h2=>
            <% End If %>
          </div>

          <% If _cogCmsNewCarModel.Banners.Any() Then %>
            <div class="slider mb-3">
              <% For Each banner In _cogCmsNewCarModel.Banners %>
                <div class="slider-item slider__slider-item">
                  <!--#include file="/COGTemplates/COGCMS/Banner.aspx" -->
                </div>
              <% Next %>
            </div>
          <% End If %>

          <div class="row mb-3">
            <% If not string.IsNullOrEmpty(_cogCmsNewCarModel.ModelForList.MenuImage) Then %>
              <div class="col-12 col-md-6">
                <figure class="lazyload_fade d-flex justify-content-center">
                  <img 
                    src="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1"
                    data-src="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=_cogCmsNewCarModel.Title%>"
                    width="400" 
                    height="300"
                    class="lazyload model__img rounded"
                    loading="lazy"
                  >
                  <noscript>
                    <img 
                      src="<%=_cogCmsNewCarModel.ModelForList.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                      alt="<%=_cogCmsNewCarModel.Title%>"
                      width="400"
                      height="300"
                    >
                  </noscript>
                </figure>
              </div>
            <% End If %>

            <% If not string.IsNullOrEmpty(_cogCmsNewCarModel.ModelForList.ListImage) Then %>
              <div class="col-12 col-md-6">
                <figure class="lazyload_fade d-flex justify-content-center">
                  <img
                    src="<%=_cogCmsNewCarModel.ModelForList.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1"
                    data-src="<%=_cogCmsNewCarModel.ModelForList.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=_cogCmsNewCarModel.Title%>"
                    class="lazyload model__img rounded"
                    loading="lazy"
                  >
                  <noscript>
                    <img
                      src="<%=_cogCmsNewCarModel.ModelForList.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                      alt="<%=_cogCmsNewCarModel.Title%>"
                    >
                  </noscript>
                </figure>
              </div>
            <% End If %>
          </div>

          <div class="m-3">
            <%=_cogCmsNewCarModel.Body%>
          </div>

          <div class="btn-group btn-group-lg d-flex mb-4">
            <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
              <a class="btn btn-outline-primary gtm-track--btn_email" href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=New%20Car%20Enquiry">Email Enquiry</a>
            <% Else %>
              <a class="btn btn-outline-primary gtm-track--btn_email" href="/contact-us/?Make=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=New%20Car%20Enquiry">Email Enquiry</a>
            <% End If %>

            <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
              <a class="btn btn-outline-primary gtm-track--btn_testdrive" href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Test%20Drive%20Request">Book a test drive</a>
            <% Else %>
              <a class="btn btn-outline-primary gtm-track--btn_testdrive" href="/contact-us/?Make=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Test%20Drive%20Request">Book a test drive</a>
            <% End If %>

            <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
              <a class="btn btn-outline-primary" href="/valuation/?Interest=<%=CAPManufacturer.Text.Replace(" ","%20")%>%20<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>">Value my car</a>
            <% Else %>
              <a class="btn btn-outline-primary" href="/valuation/?Interest=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>%20<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>">Value my car</a>
            <% End If %>

            <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
              <a class="btn btn-outline-primary" href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Finance%20Enquiry">Finance Enquiry</a>
            <% Else %>
              <a class="btn btn-outline-primary" href="/contact-us/?Make=<%=_cogCmsNewCarModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewCarModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=Finance%20Enquiry">Finance Enquiry</a>
            <% End If %>

            <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.BrochureUrl) %>
              <a class="btn btn-outline-primary" href="<%=_cogCmsNewCarModel.BrochureUrl %>" target="_blank" title="<%=_cogCmsNewCarModel.Title%> brochure"><span class="icon icon-book2"></span>Download brochure</a>
            <% End If %>
          </div>

          <div class="section enhanced-data">
            <div class="row">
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
            </div>
            
          </div>

          <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>

            <hr />

            <section>
              <h2>CAP Specification</h2>
              <% If not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>

                <% Dim BreakDownList As String() = CAPStandardEquipment.Text.Split(",")	%>
                <ul class="vehicle-spec-list vehicle-spec-list_cap">
                  <% For x As Integer = 0 To UBound(BreakDownList)%>
                    <li class="vehicle-spec-list__item"><%=BreakDownList(x)%></li>
                  <% Next %>
                </ul>
              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentDriverConvenience.Text) AndAlso CAPStandardEquipmentDriverConvenience.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="driverConvenience-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#driverConvenience-collapse" aria-expanded="true" aria-controls="driverConvenience-collapse">
                      Driver Convenience
                    </button>
                  </h2>
                  <div id="driverConvenience-collapse" class="accordion-collapse collapse" aria-labelledby="driverConvenience-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListConvenience As String() = CAPStandardEquipmentDriverConvenience.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListConvenience)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListConvenience(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentInteriorFeatures.Text) AndAlso CAPStandardEquipmentInteriorFeatures.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="interiorFeatures-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#interiorFeatures-collapse" aria-expanded="true" aria-controls="interiorFeatures-collapse">
                      Interior Features
                    </button>
                  </h2>
                  <div id="interiorFeatures-collapse" class="accordion-collapse collapse" aria-labelledby="interiorFeatures-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListInteriorFeatures As String() = CAPStandardEquipmentInteriorFeatures.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListInteriorFeatures)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListInteriorFeatures(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentExteriorFeatures.Text) AndAlso CAPStandardEquipmentExteriorFeatures.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="exteriorFeatures-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#exteriorFeatures-collapse" aria-expanded="true" aria-controls="exteriorFeatures-collapse">
                      Exterior Features
                    </button>
                  </h2>
                  <div id="exteriorFeatures-collapse" class="accordion-collapse collapse" aria-labelledby="exteriorFeatures-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListExteriorFeatures As String() = CAPStandardEquipmentExteriorFeatures.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListExteriorFeatures)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListExteriorFeatures(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentWheels.Text) AndAlso CAPStandardEquipmentWheels.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="wheels-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#wheels-collapse" aria-expanded="true" aria-controls="wheels-collapse">
                      Wheels
                    </button>
                  </h2>
                  <div id="wheels-collapse" class="accordion-collapse collapse" aria-labelledby="wheels-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListWheels As String() = CAPStandardEquipmentWheels.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListWheels)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListWheels(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentPacks.Text) AndAlso CAPStandardEquipmentPacks.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="packs-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#packs-collapse" aria-expanded="true" aria-controls="packs-collapse">
                      Packs
                    </button>
                  </h2>
                  <div id="packs-collapse" class="accordion-collapse collapse" aria-labelledby="packs-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListPacks As String() = CAPStandardEquipmentPacks.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListPacks)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListPacks(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentTrim.Text) AndAlso CAPStandardEquipmentTrim.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="trim-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#trim-collapse" aria-expanded="true" aria-controls="trim-collapse">
                      Trim
                    </button>
                  </h2>
                  <div id="trim-collapse" class="accordion-collapse collapse" aria-labelledby="trim-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListTrim As String() = CAPStandardEquipmentTrim.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListTrim)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListTrim(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>

              <% If not String.IsNullOrEmpty(CAPStandardEquipmentOnTheRoad.Text) AndAlso CAPStandardEquipmentOnTheRoad.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="onTheRoad-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#onTheRoad-collapse" aria-expanded="true" aria-controls="onTheRoad-collapse">
                      On The Road
                    </button>
                  </h2>
                  <div id="onTheRoad-collapse" class="accordion-collapse collapse" aria-labelledby="onTheRoad-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListOnTheRoad As String() = CAPStandardEquipmentOnTheRoad.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListOnTheRoad)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListOnTheRoad(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>
              
              <% If not String.IsNullOrEmpty(CAPStandardEquipmentService.Text) AndAlso CAPStandardEquipmentService.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="service-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#service-collapse" aria-expanded="true" aria-controls="service-collapse">
                      Service
                    </button>
                  </h2>
                  <div id="service-collapse" class="accordion-collapse collapse" aria-labelledby="service-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListService As String() = CAPStandardEquipmentService.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListService)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListService(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>
              
              <% If not String.IsNullOrEmpty(CAPStandardEquipmentServiceWarranty.Text) AndAlso CAPStandardEquipmentServiceWarranty.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="serviceWarranty-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#serviceWarranty-collapse" aria-expanded="true" aria-controls="serviceWarranty-collapse">
                      Service Warranty
                    </button>
                  </h2>
                  <div id="serviceWarranty-collapse" class="accordion-collapse collapse" aria-labelledby="serviceWarranty-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListServiceWarranty As String() = CAPStandardEquipmentServiceWarranty.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListServiceWarranty)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListServiceWarranty(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>
              
              <% If not String.IsNullOrEmpty(CAPStandardEquipmentSecurity.Text) AndAlso CAPStandardEquipmentSecurity.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="security-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#security-collapse" aria-expanded="true" aria-controls="security-collapse">
                      Security
                    </button>
                  </h2>
                  <div id="security-collapse" class="accordion-collapse collapse" aria-labelledby="security-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListSecurity As String() = CAPStandardEquipmentSecurity.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListSecurity)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListSecurity(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>
              
              <% If not String.IsNullOrEmpty(CAPStandardEquipmentSafety.Text) AndAlso CAPStandardEquipmentSafety.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="safety-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#safety-collapse" aria-expanded="true" aria-controls="safety-collapse">
                      Safety
                    </button>
                  </h2>
                  <div id="safety-collapse" class="accordion-collapse collapse" aria-labelledby="safety-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListSafety As String() = CAPStandardEquipmentSafety.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListSafety)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListSafety(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>
              
              <% If not String.IsNullOrEmpty(CAPStandardEquipmentTechnical.Text) AndAlso CAPStandardEquipmentTechnical.Text <> "~" Then %>

                <div class="accordion-item">
                  <h2 class="accordion-header" id="technical-heading">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#technical-collapse" aria-expanded="true" aria-controls="technical-collapse">
                      Technical
                    </button>
                  </h2>
                  <div id="technical-collapse" class="accordion-collapse collapse" aria-labelledby="technical-heading" data-bs-parent="#capSpecAccordion">
                    <div class="accordion-body">
                      <% Dim BreakDownListTechnical As String() = CAPStandardEquipmentTechnical.Text.Split(",") %>
                      <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListTechnical)%>
                          <li class="vehicle-spec-list__item"><%=BreakDownListTechnical(x)%></li>
                        <% Next %>
                      </ul>
                    </div>
                  </div>
                </div>

              <% End If %>
            </section>

          <% Else If _cogCmsNewCarModel.Specification.Any() %>

            <hr />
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
                      <div class="mb-3"> 
                        <cog:cogcapsearchfueldd_v1 id="Fuel" runat="server" topvalue="Fuel" CssClass="form-control" />
                      </div>  
                    </div> 
                    <div class="col-12 col-md-6 col-xl-5th">
                      <div class="mb-3">  
                        <cog:cogcapsearchtransmissiondd_v1 id="Transmission" runat="server" topvalue="Transmission" CssClass="form-control" />
                      </div>
                    </div>
                    <div class="col-12 col-md-6 col-xl-5th">
                      <div class="mb-3">
                        <cog:cogcapsearchversionshortdd_v1 id="Trim" runat="server" topvalue="Model Variant" CssClass="form-control" />
                      </div>
                    </div>
                    <div class="col-12 col-md-6 col-xl-5th">
                      <div class="mb-3">
                        <cog:cogcapsearchversiondd_v1 id="Version" runat="server" topvalue="Version" CssClass="form-control" />
                      </div>
                    </div>
                    <div class="col-12 col-xl-5th">
                      <div class="mb-3">
                        <cog:cogcapsearchbutton_v1 id="COGCapSearchButton_V1" runat="server" targetpage="default.aspx" buttontext="Update" CssClass="btn btn-primary full-width" />
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <!-- end: version select -->

          <% End If %>

          <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>

            <%
              CAPVersionRepeater.Make = CAPManufacturer.Text
              CAPVersionRepeater.Model = CAPModel.Text
              CAPVersionRepeater.BodyType = CAPBodyType.Text
              CAPVersionRepeater.LoadData() 
            %>

            <COG:CAPVersionRepeater runat="server" ID="CAPVersionRepeater" Template="/COGTemplates/Vehicles/CAPVersionRepeat.ascx" LoadOnPageLoad="False"/>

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
          <% Else If _cogCmsNewCarModel.TechnicalData.Any() %>

            <hr />
            <h2 class="heading_subtitle">CMS Technical Details</h2>
            <table>
              <% For Each technicalDataItem In _cogCmsNewCarModel.TechnicalData %>
              <tr>
                <th><%=technicalDataItem.Label%></th>
                <td><%=technicalDataItem.Value%></td>
              </tr>
              <% Next %>
            </table>
          <% End If %>

          <% If _cogCmsNewCarModel.Gallery.Any() %>
            <hr />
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
          <% 
          If Not String.IsNullOrEmpty(_cogCmsNewCarModel.Grid) Then
            Response.Write(_cogCmsNewCarModel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
          End If
          %>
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
    
    <% End If %>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

  <!--<div style="display: none;">
    <div id="blueskybox"><a href="#"><img src="img/offers/dummy-offer.png" width="940" alt="A Dummy Offer Image"></a></div>
  </div>-->
</body>
</html>
