<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGDealerDetailsLoader.vb" Inherits="COGDealerDetailsLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title></title>
  <meta name="description" content="">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>
  <script>
    window.dataLayer.push({
      pageType: 'Dealership Details',
    })

    window.bsk = {pageType: 'Dealership Details'}

    var dealershipInfo = {
      name: `<%= DealershipName.Text %>`,
      contact: {
        phone: `<%= DealershipPhone.Text %>`,
      },
      address: {
        line1: `<%= DealershipAddress1.Text %>`, 
        line2: `<%= DealershipAddress2.Text %>`,
        town: `<%= DealershipTown.Text %>`,
        postCode: `<%= DealershipPostcode.Text %>`,
      },
      location: {
        lat: `<%= Latitude.Text %>`,
        long: `<%= Longitude.Text %>`,
      },
    }

    var myLocation = {
      postCode: `<%= Request("COGPostcode" )%>`,
    }
  </script>
</head>
<body class="page">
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

  <%
    ' Sanitise Dealer Name for URL '
    Dim urlName As String = DealershipName.Text.ToLower()
    urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
    urlName = Regex.Replace(urlName, "\s+", " ").Trim()
    urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
    urlName = Regex.Replace(urlName, "\s", "-")

    Dim _cogCmsBodyPanel As CogCmsPanelItem = CmsPanelService.GetPanel("about_" & Dealerships_ID.Text)
    Dim _cogCmsHoursPanel As CogCmsPanelItem = CmsPanelService.GetPanel("hours_" & Dealerships_ID.Text)
  %>

  <!--#include file="/inc/tracking/schema/dealership.aspx" -->

  <!--#include file="/inc/components/header.aspx" -->

  <div class="container">
    <h1><%=DealershipName.Text%></h1>

    <section class="section dealership__actions">
      <ul class="dealership__actions">
        <li class="dealership__action">
          <a href="#contact-us" class="dealership__action-link">
            <i class="fa-solid fa-envelope"></i>
            Enquire Now
          </a>
        </li>

        <li class="dealership__action">
          <a href="#dealership__address" class="dealership__action-link">
            <i class="fa-solid fa-location-dot"></i>
            Address Details
          </a>
        </li>
        
        <% If InStr(_cogCmsHoursPanel.Grid, "row") Then %>
          <li class="dealership__action">
            <a href="#dealership__hours" class="dealership__action-link">
              <i class="fa-solid fa-clock"></i>
              Opening Times
            </a>
          </li>
        <%End If%>

        <li class="dealership__action">
          <a href="#dealership__stock" class="dealership__action-link">
            <i class="fa-solid fa-car"></i>
            Used Vehicle Stock
          </a>
        </li>
      </ul>
    </section>

    <main class="section main dealership__information" id="dealership__information">      
      <div class="dealership__summary">
        <address id="dealership__address" class="dealership__address">
          <strong><%=DealershipName.Text%>, </strong>
          <br>
          <% If Not DealershipAddress1.Text = "" Then %>
            <%=DealershipAddress1.Text%>, 
            <br>
          <% End If %>
          <% If Not DealershipAddress2.Text = "" Then %>
            <%=DealershipAddress2.Text%>, 
            <br>
          <% End If %>
          <%=DealershipTown.Text%>, 
          <br>
          <%=DealershipPostcode.Text%>
        </address>
        <p class="dealership__tel">
          Tel: <a href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>"><%=DealershipPhone.Text%></a>
        </p>
        <p class="dealership__contact">
          <a class="btn btn-primary" href="/contact-us/?Dealership=<%=Dealerships_ID.Text%>">
            Contact Us
          </a>
        </p>
      </div>

      <div id="map-canvas" class="dealership__map"></div>
    </main>
    
    <section id="dealership__about" class="section dealership__about">
      <h2>About this dealership</h2>
      <% 
      If Not String.IsNullOrEmpty(_cogCmsBodyPanel.Grid) Then
        Response.Write(_cogCmsBodyPanel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
      End If
      %>
    </section>

    <section id="dealership__hours" class="section dealership__hours">
      <h2>Opening Hours</h2>
      <% 
      If Not String.IsNullOrEmpty(_cogCmsHoursPanel.Grid) Then
        Response.Write(_cogCmsHoursPanel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
      End If
      %>
    </section>

    <section class="section dealership__enquire" id="dealership__enquire">
      <h2>Enquire</h2> 
        <p>Fill out the form below and let us know how we can help and a member of the team will be in touch as soon as possible.</p>
        <!--#include file="/inc/forms/dealership-contact.aspx" -->
    </section>

    <%
      DealersshipStock.Hardcodedquery = "COGDealerID=" + Dealerships_ID.Text
      DealersshipStock.LoadUsedCarData()
    %>

    <section id="dealership__stock" class="section dealership__stock">
      <h2>Stock at this location</h2>
      <% If DealersshipStock.GetCount = 0 Then %>
        <COG:COGDynamicRepeater_V1 id="DealersshipStock" runat="server" carsperpage="3" template="/COGTemplates/Vehicles/FeaturedCars.ascx"/>
      <% Else %>
        <p>No Stock at this location</p>
      <% End If %>

      <% If DealersshipStock.GetCount > 2 Then %>
        <a href="/used-car-results.aspx?COGDealerID=<%= Dealerships_ID.Text %>" class="btn btn-primary dealership__more-stock">More Stock</a>
      <% End If %>
    </section>       

  </div>    


  <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

  <COG:GoogleMapsAPIKey runat="server" ID="GoogleMapsAPIKey" />

</body>
</html>