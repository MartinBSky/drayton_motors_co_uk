<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGDealerDetailsLoader.vb" Inherits="COGDealerDetailsLoader" %>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title></title>
    <meta name="description"
        content="">
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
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

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <asp:Literal ID="DealerID"
            runat="server"
            visible="false" />
        <asp:Literal ID="Dealerships_ID"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipName"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipAddress1"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipAddress2"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipAddress3"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipTown"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipPostcode"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipPhone"
            runat="server"
            visible="false" />
        <asp:Literal ID="DealershipManufacturers"
            runat="server"
            visible="false" />
        <asp:Literal ID="Latitude"
            runat="server"
            visible="false" />
        <asp:Literal ID="Longitude"
            runat="server"
            visible="false" />
        <asp:Literal ID="GenericHTML1"
            runat="server"
            visible="false" />
        <asp:Literal ID="GenericHTML2"
            runat="server"
            visible="false" />
        <asp:Literal ID="GenericHTML3"
            runat="server"
            visible="false" />
        <asp:Literal ID="GenericHTML4"
            runat="server"
            visible="false" />
        <asp:Literal ID="GenericHTML5"
            runat="server"
            visible="false" />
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
        <main class="my-5 pt-5">
            <div class="container-lg">
                <div class="row">
                    <div class="col-12 col-md-6 col-xxl-5 dealer__welcome">
                        <h1>Welcome to <%=DealershipName.Text%></h1>
                        <% modifyAndRenderGrid(_cogCmsBodyPanel.Grid) %>
                    </div>
                    <div class="col-12 col-md-6 offset-xxl-2 col-xxl-5">
                        <h3>Find us </h3>
                        <div class="row">
                            <div class="col-12 col-md-4">
                                <address id="dealership__address"
                                    class="dealership__address">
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
                                    Sales: <a href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>"><%=DealershipPhone.Text%></a>
                                </p>
                            </div>
                            <div class="col-12 col-md-8 col-xxl-7">
                                <div class="row">
                                    <%
                    If GenericHTML1.Text <> "" Then
                      Dim array As String() = GenericHTML1.Text.Split(",")
                      For Each item As String In array
                        Response.Write("<div class=""col-12 col-md-6 mb-3""><i class=""fal text-success fa-check-circle me-2""></i><span>" & item & "</span></div>")
                      Next
                    End If
                  %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!--#include file="/inc/modules/spotlights/site.aspx" -->
            <section id="dealership__hours"
                class="section dealership__hours  bg-light">
                <div class="container">
                    <h2 class="mb-md-0">Opening Hours</h2>
                    <% modifyAndRenderGrid(_cogCmsHoursPanel.Grid) %>
                </div>
            </section>
            <%
        FeaturedStock.Hardcodedquery = "COGDealerID=" + Dealerships_ID.Text
        FeaturedStock.LoadUsedCarData()
      %>
            <% If FeaturedStock.GetCount > 0 Then %>
            <section id="dealership__stock"
                class="section dealership__stock">
                <div class="container text-center">
                    <h2 class="mb-4">Latest stock</h2>
                    <div class="carousel">
                        <COG:COGDynamicRepeater_V1 id="FeaturedStock"
                            runat="server"
                            carsperpage="3"
                            template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
                    </div>
                    <div class="carousel">
                        <COG:COGDynamicRepeater_V1 id="Testimonials_Repeater"
                            runat="server"
                            carsperpage="3"
                            template="/COGTemplates/Testimonials/TestimonialsRepeater.ascx" />
                    </div>
                    <% If FeaturedStock.GetCount > 2 Then %>
                    <a href="/used-cars/?COGDealerID=<%= Dealerships_ID.Text %>"
                        class="btn btn-primary dealership__more-stock">More Stock</a>
                    <% End If %>
                </div>
            </section>
            <% End If %>
            </div>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <%--
    <COG:GoogleMapsAPIKey runat="server"
        ID="GoogleMapsAPIKey" />
    --%>
</body>

</html>