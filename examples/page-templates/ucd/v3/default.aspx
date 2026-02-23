<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en" class="no-js">
<!--<![endif]-->

<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Used (RegYear)(Manufacturer)(Model)(Version)&pound;(Price)(Mileage)miles (Colour)| (Website_Name)</title>
  <meta name="description"
    content="Buy a used (RegYear)(Colour)(Manufacturer)(Model)(Version)with (Mileage)miles on the clock for &pound;(Price)from (Website_Name).">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->

    <!-- Open Graph meta tags -->
    <%= "<meta property=""og:url"" content=""" + COGUsedURL.Text + """ />" %>
    <meta property="og:site_name" content="<%=Website_Name.Text %>" />
    <meta property="og:type" content="article" />
    <meta property="og:locale" content="en_GB" />
    <%= "<meta property=""og:title"" content=""" + "Used " + RegYear.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + " £" + Price.Text + " " + Mileage.Text + " miles - " + Colour.Text + " | " + DealershipName.Text + " | " + Website_Name.Text + """ />" %>
    <%= "<meta property=""og:description"" content=""" + "Buy a used " + RegYear.Text + " " + Colour.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + " with " + Mileage.Text + " miles on the clock for" + " £" + Price.Text + " from " + Website_Name.Text + " at " + DealershipName.Text + "." + """ />" %>
    <meta property="og:image" content="<%=Images.ImageUrl%>" />
    <meta property="og:image:type" content="image/jpeg" />
    <%= "<meta property=""og:image:alt"" content=""" + Colour.Text + " " + RegYear.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + """ />" %>
    <!-- /Open Graph meta tags -->

  </asp:PlaceHolder>
</head>

<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <COG:COGShowData_V1 ID="COGShowData_V1" runat="server" PageType="UsedCarPage" DynamicPageTitle="False"
      UseViewCount="True" ShowWebzation="False" ShowCodeWeaver="False" CarNotFoundPage="/car-not-found/"
      CarNotFoundPageAppendUsedCarQueryString="True" />
    <asp:Literal runat="server" ID="Stock_ID" visible="false" />
    <asp:Literal runat="server" ID="Auto_ID" visible="false" />
    <asp:Literal runat="server" ID="RegNumber" visible="false" />
    <asp:Literal runat="server" ID="RegYear" visible="false" />
    <asp:Literal runat="server" ID="RegPlate" visible="false" />
    <asp:Literal runat="server" ID="Manufacturer" visible="false" />
    <asp:Literal runat="server" ID="Model" visible="false" />
    <asp:Literal runat="server" ID="Version" visible="false" />
    <asp:Literal runat="server" ID="Doors" visible="false" />
    <asp:Literal runat="server" ID="BodyType" visible="false" />
    <asp:Literal runat="server" ID="DiscountPrice" visible="false" />
    <asp:Literal runat="server" ID="Price" visible="false" />
    <asp:Literal runat="server" ID="DealerID" visible="false" />
    <asp:Literal runat="server" ID="DealershipName" visible="false" />
    <asp:Literal runat="server" ID="Colour" visible="false" />
    <asp:Literal runat="server" ID="Mileage" visible="false" />
    <asp:Literal runat="server" ID="FuelType" visible="false" />
    <asp:Literal runat="server" ID="Transmission" visible="false" />
    <asp:Literal runat="server" ID="Options" visible="false" />
    <asp:Literal runat="server" ID="Notes" visible="false" />
    <asp:Literal runat="server" ID="CO2" visible="false" />
    <asp:Literal runat="server" ID="MPG" visible="false" />
    <asp:Literal runat="server" ID="TaxCost" visible="false" />
    <asp:Literal runat="server" ID="Vat" visible="false" />
    <asp:Literal runat="server" ID="IsNewCar" visible="false" />

    <asp:Literal runat="server" ID="POA" Visible="false" />
    <asp:Literal runat="server" ID="DateAdded" Visible="false" />
    <asp:Literal runat="server" ID="LastModifiedDate" Visible="false" />
    <asp:Literal runat="server" ID="DaysInStock" Visible="false" />

    <asp:Literal runat="server" ID="Acceleration0To60" visible="false" />
    <asp:Literal runat="server" ID="BHP" visible="false" />
    <asp:Literal runat="server" ID="Torque" visible="false" />
    <asp:Literal runat="server" ID="MaxSpeedMPH" visible="false" />
    <asp:Literal runat="server" ID="Aspiration" visible="false" />
    <asp:Literal runat="server" ID="DriveAxle" visible="false" />
    <asp:Literal runat="server" ID="EngineSize" visible="false" />
    <asp:Literal runat="server" ID="UrbanMPG" visible="false" />
    <asp:Literal runat="server" ID="ExtraUrbanMPG" visible="false" />
    <asp:Literal runat="server" ID="HeightMM" visible="false" />
    <asp:Literal runat="server" ID="LengthMM" visible="false" />
    <asp:Literal runat="server" ID="WidthMM" visible="false" />
    <asp:Literal runat="server" ID="KerbWeight" visible="false" />
    <asp:Literal runat="server" ID="GrossWeight" visible="false" />
    <asp:Literal runat="server" ID="MarketSegment" visible="false" />
    <asp:Literal runat="server" ID="Bore" visible="false" />
    <asp:Literal runat="server" ID="Stroke" visible="false" />
    <asp:Literal runat="server" ID="Cylinders" visible="false" />
    <asp:Literal runat="server" ID="FuelDelivery" visible="false" />
    <asp:Literal runat="server" ID="DriveType" visible="false" />
    <asp:Literal runat="server" ID="EngineLocation" visible="false" />
    <asp:Literal runat="server" ID="ForwardGears" visible="false" />
    <asp:Literal runat="server" ID="Seats" visible="false" />
    <asp:Literal runat="server" ID="ValvesPerCylinder" visible="false" />
    <asp:Literal runat="server" ID="TaxBand" visible="false" />
    <asp:Literal runat="server" ID="IsSold" visible="false" />
    <asp:Literal runat="server" ID="IsReserved" visible="false" />
    <asp:Literal runat="server" ID="IsExDemoCar" visible="false" />
    <asp:Literal runat="server" ID="VideoURL" visible="false" />
    <asp:Literal runat="server" ID="ManagersSpecial" Visible="false" />
    <asp:Literal runat="server" ID="FranchiseApproved" Visible="false" />
    <asp:Literal runat="server" ID="COGUsedURL" Visible="false" />
    <asp:Literal runat="server" ID="InsuranceGroup" Visible="false" />
    <asp:Literal runat="server" ID="ColourGroup" Visible="false" />

    <asp:Image ID="Images" runat="server" Width="300" visible="false" />
    <asp:Literal runat="server" ID="Images_51" Visible="false" />

    <%
  'Vehicle View Count'
  VehicleViewCount.RegNumber = RegNumber.Text
  VehicleViewCount.LoadData()
  %>

    <%
  'Vehicle Image Count'
  Dim imageCount As Integer = Images_51.Text.Split(",").Count
  'Image Count array to be used in gallery loop'
  Dim imagePath As String() = Images_51.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries)
  %>

    <%
  'Page template passed to dataLayer'
  Dim pageTemplate as String = "Group"
  %>

    <%
    Dim Str As String = "Anti-lock Brake System (ABS),Dynamic brake lights,Electronic Stability Program (ESP),Power assisted brakes,Tyre pressure monitor,Variable interval front wiper,Exterior temperature display,Travel data recorder,Trip computer,Windscreen heating,Hill hold,Power Assisted Steering,Rev counter,Traction control,Auxiliary input socket,OEM sound system,USB input,Body coloured bumpers,Automatic headlight activation,Daytime running lights,12V power outlet in luggage area,Coat hook,Front head restraints,Front interior 12V power outlet,Rear headrests,Steering wheel rake adjustment,Seat back map pockets,Solid Paint,3x3 point rear seat belts,Curtain airbags,Drivers airbag,Emergency door unlock,Front side airbags,Isofix child seat anchor points,Manual child proof locks,Passenger airbag,Passenger airbag deactivation,Seatbelt load limiter,Seatbelt pretensioners - Front,Seatbelt reminder,Folding rear seats,Split folding rear seat,Alarm,Immobiliser,Remote central locking,Cloth seat upholstery,Steel wheels,Tyre repair kit,Front electric windows,Rain sensor,Rear window heating,Rear wiper"
  %>

    <!--#include file="/inc/tracking/datalayer/datalayer-used-details.aspx" -->
    <!--#include file="/inc/modules/petite/shortlist-plus/props-object-ucd.aspx" -->
    <!--#include file="/inc/tracking/schema/used-car-details.aspx" -->

    <!--#include file="/inc/components/header.aspx" -->
    <!--#include file="/inc/partials/ucd/sticky.aspx" -->

    <main class="main mb-5" id="main">


      <div class="container-fluid">
        <div class="row">
          <div class="col-12 px-0">
            <bsk-gallery
              is="full-width"
              manufacturer="SEAT"
              model="IBIZA"
              version="Sport"
              mileage="12,333"

              images="fbe73d57-63b1-450b-87f1-88d1ef879908,371d1eb7-e92d-4acd-b9e2-e9b9d4923439,66702a92-fc5d-4af9-9284-f16b757f3df8,f1df53b2-1147-4c16-bbb4-3cf2a833583a,ba642185-eff7-487b-a092-6bc65f4c8fb9,3240b912-9fcd-425c-9869-3878a4c4d280,1faaa042-33ec-451e-985b-db670a704f14,b025ce5d-f135-44b6-877f-06f984498f6a,994c023b-6515-456e-93f7-8ea341cee3da,76500894-ac5f-4e81-8a01-413ca92643bd,277d09ad-9b24-4fcb-b49e-e2b200a0e51c,d0118adb-0ad5-42c1-8262-5b0bba76adb8,cc14599d-f4c3-4112-9997-0a602c5e328e,65d73e76-e89b-4b10-bc47-12f8c64537c2,0f7ea08a-04f1-4689-8a20-75a12b9e9223,6c370740-d120-4518-b557-0400f0d01bf3,b2e20339-83b7-4fdf-a75b-08f799c6742c,d88c374b-15c6-4fba-8624-f4a79c58b88b,bf02b684-8c4c-45ee-a9ff-3415d5cf2b5d,3989f86a-ac85-4c46-b725-54aa47182aa0,983d0f6f-f43a-4099-be84-b41335b33868,f6fecfcf-69ea-4006-b1ed-d1cde519b69e,d33eb065-3086-45d4-9fcb-a73802c2be1e,7348a718-8e10-4091-94d8-5fb2a5c2894b,cc7de382-32d1-4329-997c-08066622f199,45fe2211-d7b1-476c-a7dd-42c4a575d2e1,835b4364-5103-4f90-a655-95ba3c4a369e,5c3964c9-eb8e-4582-bc90-d4ae56b12d3e,185e8128-b54a-47ce-b62a-58352d336e72,8cd12115-1a13-41ba-9be0-1079d4222dce,181f7c42-1efe-48a6-80a3-fd293139e0cd,28ed77c8-597f-4901-8f81-c24396a7684b,46b282af-eb4d-446e-a7c0-d63ddc24de0f,84431141-77db-42af-bebf-ddff59846850,8aa79602-992e-4858-905f-71dcdb56c6a2,527c81a1-1243-4a86-bc96-576a588d4045,ad367f05-dac1-4a08-acc5-835052b8357c,6e117729-5d24-40e3-a0f6-2422c195a755,e5f406d0-0104-4562-9099-8358cac4adc2,ea76e41a-68e8-4ffd-b500-bdc58d918d76,7de3499d-998e-4879-ba12-632eab3582ad,9b7bfc6a-d2fc-4a2d-8e19-199582fad4e5,08e44c33-d446-471a-b45f-6cec5c0fc53f,e7971fce-970b-4a37-9295-96c49dfe4497">

              <span slot="shortlist" class="position-absolute">
                <bsk-shortlist-local-heart data="<%= PropObj %>" child-class="text-dark"></bsk-shortlist-local-heart>
              </span>

              <span slot="gallery-actions" class="position-absolute">
                <bsk-launch-gallery></bsk-launch-gallery>
                <bsk-launch-video></bsk-launch-video>
              </span>

            </bsk-gallery>
          </div>

        </div>
      </div>
      <section class="bg-light w-100">
        <div class="container-xxl">
          <div class="row">
            <div class="col-12">
              <bsk-gallery-actions is="buttons" class="d-block">
                <span slot="actions">
                  <bsk-launch-page-share>
                    <bsk-page-share></bsk-page-share>
                  </bsk-launch-page-share>
                  <bsk-launch-gallery ></bsk-launch-gallery>
                  <bsk-launch-print-details link-url="/COG/COGPDF/COGCreatePDF.aspx?INCLUDE=_PRINT&ID=<%=Stock_ID.Text %>"
                  >
                </bsk-launch-print-details>
                </span>
              </bsk-gallery-actions>
            </div>
          </div>
          <div class="row py-xl-5">
            <div class="col-12 col-lg-6">
              <!--#include file="/inc/partials/ucd/hero/info-v3.aspx" -->
            </div>
            <div class="col-12 col-lg-6">
              <h2 class="flex-c-col bg-white p-5" style="height: max(350px, 30vw);">CW API SECTION</h2>
            </div>
          </div>
        </div>
      </section>


      <div class="container-fluid bg-white py-5">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <h2 class="h1 text-center pb-3">Vehicle details</h2>
              <bsk-tabs tabs="Features,Specification,Opening Hours" active-index="1">
                <div slot="features">
                  <h2>Features</h2>
                  <bsk-features-list row-cols="row-cols-sm-2 row-cols-lg-3 row-cols-xl-4 row-cols-xxl-5" features="<%= Options.Text %>" fa-icon="fa-regular fa-circle-check"></bsk-features-list>
                </div>
                <div slot="specification">
                  <h2>Technical Information</h2>
                    <bsk-specs-table
                    row-cols="row-cols-sm-2 row-cols-lg-3 row-cols-xl-4 row-cols-xxl-5"
                    table-class="table-hover"
                    specs='{
                    "0-60 time": "<%=Acceleration0To60.Text%>",
                    "Tax Band" : "<%=TaxBand.Text%>",
                    "Seats" : "<%=Seats.Text%>",
                    "Valves Per Cylinder" : "<%=ValvesPerCylinder.Text%>",
                    "Forward Gears" : "<%=ForwardGears.Text%>",
                    "Engine Location" : "<%=EngineLocation.Text%>",
                    "Drive Type" : "<%=DriveType.Text%>",
                    "Fuel Delivery" : "<%=FuelDelivery.Text%>",
                    "Cylinders" : "<%=Cylinders.Text%>",
                    "Stroke" : "<%=Stroke.Text%>",
                    "Bore" : "<%=Bore.Text%>",
                    "Market Segment" : "<%=MarketSegment.Text%>",
                    "Gross Weight" : "<%=GrossWeight.Text%>",
                    "Kerb Weight" : "<%=KerbWeight.Text%>",
                    "Width (mm)" : "<%=WidthMM.Text%>",
                    "Length (mm)" : "<%=LengthMM.Text%>",
                    "Height (mm)" : "<%=HeightMM.Text%>",
                    "MPG (extra urban)" : "<%=ExtraUrbanMPG.Text%>",
                    "MPG (urban)" : "<%=UrbanMPG.Text%>",
                    "Engine Size" : "<%=EngineSize.Text%>",
                    "Drive Axle" : "<%=DriveAxle.Text%>",
                    "Aspiration" : "<%=Aspiration.Text%>",
                    "Max Speed (mph)" : "<%=MaxSpeedMPH.Text%>",
                    "Torque" : "<%=Torque.Text%>",
                    "BHP" : "<%=BHP.Text%>"
                    }'>
                    </bsk-specs-table>
                </div>
                <div slot="opening-hours">

                  <bsk-opening-hours is="map">

                    <span slot="card-one">
                        <bsk-opening-hours-card title="Sales" is="tabs">
                            <span slot="address">
                                <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                                </bsk-location-address>
                            </span>
                            <span slot="contact">
                                <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
                            </span>
                            <span slot="table">
                                <bsk-location-hours monday="09:30 - 20:00" tuesday="09:30 - 20:00" wednesday="09:30 - 20:00"
                                    thursday="09:30 - 20:00" friday="09:30 - 20:00" saturday="09:30 - 20:00" sunday="09:30 - 20:00">
                                </bsk-location-hours>
                            </span>
                        </bsk-opening-hours-card>
                    </span>

                    <span slot="iframe">
                        <iframe class="w-100 mw-100"
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2414.686867880462!2d-2.006985823016344!3d52.755884218738295!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x487a0b38e9898b17%3A0xa461df485a3af42b!2sCannock%20Chase%20AONB!5e0!3m2!1sen!2suk!4v1689176037347!5m2!1sen!2suk"
                            width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy"
                            referrerpolicy="no-referrer-when-downgrade"></iframe>
                    </span>

                </bsk-opening-hours>

                </div>
              </bsk-tabs>
            </div>

          </div>
        </div>
      </div>

      <div class="container-fluid">
        <!-- specs : START -->
        <bsk-article-full-width title="Specs" class="d-block">
          <span slot="article-body-copy">
            We have highlighted a few of the main features.
          </span>
          <span slot="article-icons" class="flex-c flex-wrap gap-3 py-2">

            <bsk-cap-data-point is="grid" data-title="Mileage"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/wheel.png" data-value="31,789"
              data-unit="miles"></bsk-cap-data-point>
            <bsk-cap-data-point is="grid" data-title="Road Tax"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/calender.png" data-value="-"
              data-unit="miles"></bsk-cap-data-point>
            <bsk-cap-data-point is="grid" data-title="Top Speed"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/speedo.png" data-value="115"
              data-unit="miles"></bsk-cap-data-point>
            <bsk-cap-data-point is="grid" data-title="Insurance"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/shield.png" data-value="Group ~"
              data-unit="miles"></bsk-cap-data-point>
            <bsk-cap-data-point is="grid" data-title="Acceleration"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/speedo.png" data-value="11.2"
              data-unit="seconds"></bsk-cap-data-point>
            <bsk-cap-data-point is="grid" data-title="Engine power"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/disc-brake.png" data-value="bhp"
              data-unit="miles"></bsk-cap-data-point>

          </span>
          <span slot="article-cta">
            <a class="btn btn-primary" href="/">View All Technical Info</a>
          </span>
        </bsk-article-full-width>
        <!-- specs : END -->
      </div>

      <div>
        <bsk-cta-section-full-width is="part-exchange" title="Part exchange your vehicle"
          body-text="Enter your registration number and mileage to get a free valuation today."
          btn-text="Get a Free Valuation" single="false" aspectRatio="16/9"
          img-src="https://b.cogcms.co.uk/media/mvvpjxkg/valuation-bg-min.jpg">
        </bsk-cta-section-full-width>
      </div>

      <section class="container-fluid px-0">
        <bsk-opening-hours is="tabs" tab-one="Sales" tab-two="Rental" tab-three="Service" class="d-block bg-light py-5">

          <!-- dealership location one : START -->
          <span slot="card-one">
            <bsk-opening-hours-card title="Sales" is="tabs">
              <span slot="address">
                <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                </bsk-location-address>
              </span>
              <span slot="contact">
                <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
              </span>
              <span slot="table">
                <bsk-location-hours monday="09:30 - 20:00" tuesday="09:30 - 20:00" wednesday="09:30 - 20:00"
                  thursday="09:30 - 20:00" friday="09:30 - 20:00" saturday="09:30 - 20:00" sunday="09:30 - 20:00">
                </bsk-location-hours>
              </span>
            </bsk-opening-hours-card>
          </span>
          <!-- dealership location one : END -->

          <!-- dealership location two : START -->
          <span slot="card-two">
            <bsk-opening-hours-card title="Rental" is="tabs">
              <span slot="address">
                <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                </bsk-location-address>
              </span>
              <span slot="contact">
                <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
              </span>
              <span slot="table">
                <bsk-location-hours monday="09:30 - 20:00" tuesday="09:30 - 20:00" wednesday="09:30 - 20:00"
                  thursday="09:30 - 20:00" friday="09:30 - 20:00" saturday="09:30 - 20:00" sunday="09:30 - 20:00">
                </bsk-location-hours>
              </span>
            </bsk-opening-hours-card>
          </span>
          <!-- dealership location two : END -->

          <!-- dealership location three : START -->
          <span slot="card-three">
            <bsk-opening-hours-card title="Service" is="tabs">
              <span slot="address">
                <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                </bsk-location-address>
              </span>
              <span slot="contact">
                <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
              </span>
              <span slot="table">
                <bsk-location-hours monday="09:30 - 20:00" tuesday="09:30 - 20:00" wednesday="09:30 - 20:00"
                  thursday="09:30 - 20:00" friday="09:30 - 20:00" saturday="09:30 - 20:00" sunday="09:30 - 20:00">
                </bsk-location-hours>
              </span>
            </bsk-opening-hours-card>
          </span>
          <!-- dealership location three : END -->

          <span slot="iframe">
            <iframe class="w-100 mw-100"
              src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2414.686867880462!2d-2.006985823016344!3d52.755884218738295!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x487a0b38e9898b17%3A0xa461df485a3af42b!2sCannock%20Chase%20AONB!5e0!3m2!1sen!2suk!4v1689176037347!5m2!1sen!2suk"
              width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy"
              referrerpolicy="no-referrer-when-downgrade"></iframe>
          </span>

        </bsk-opening-hours>
      </section>

      <section class="bg-dark py-5 text-white">
        <bsk-article-full-width title="Why Buy A Boilerplate Approved Car?">
          <span slot="article-body-copy">
            Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod lorem nec risus fringilla,
            eget luctus est pharetra. Phasellus pharetra tempor enim, nec laoreet neque eleifend at.
          </span>
          <span slot="article-icons" class="flex-c flex-wrap gap-3 pt-3">
            <bsk-article-icon-stacked title="1 year warranty included"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/white-clipboard.png" card-text="">
            </bsk-article-icon-stacked>
            <bsk-article-icon-stacked title="2 years servicing included"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/ticked-clipboard.png" card-text="">
            </bsk-article-icon-stacked>
            <bsk-article-icon-stacked title="2 years roadside assistance"
              img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/breakdown.png" card-text="">
            </bsk-article-icon-stacked>

          </span>
          <span slot="article-cta">
            <div class="flex-c-col gap-5">
              <a class="btn btn-primary" href="/reserve-online/">Find out more</a>
            </div>
          </span>
        </bsk-article-full-width>
      </section>

      <%
    Featured_Offers.Category = Model.Text
    Featured_Offers.LoadOfferData()
    %>
      <% If Featured_Offers.GetCount <> 0 Then %>
      <div class="container">
        <div class="row">
          <COG:COGDynamicRepeater_V1 ID="Featured_Offers" runat="server" ItemsPerPage="4"
            Template="/COGTemplates/Offers/OffersRepeater.ascx" DataType="OfferData" LoadOnPageLoad="false" />
        </div>
      </div>
      <% End If %>

      <%
    If Repeater_Carousel.GetCount = 0 Then
      YouMightLike.Visible = False
    End If
    %>
      <asp:Panel runat="server" ID="YouMightLike">
        <div class="container">
          <div class="row">
            <div class="col">
              <div class="carousel carousel_vehicles">
                <COG:COGDynamicRepeater_V1 id="Repeater_Carousel" ShowSimilar="True" runat="server"
                  RandomizeResults="true" carsperpage="12" template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
              </div>
            </div>
          </div>
        </div>
      </asp:Panel>

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

    <COG:CogCastV2 ID="CogCastV21" JQueryLoaded="true" FancyBoxLoaded="true" ShowOptinBox="true" runat="server"
      ButtonText="CogCast" HideButton="true" BackgroundColour="#f3f3f3" TextColour="#463b4d" ButtonTextColour="#ffffff"
      ButtonColour="#000000" SendToBlueskyLMS="True" />

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script src="/js/used-car-details.js"></script>
</body>

</html>