<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsNewCarsSection As CogCmsNewCarsSection = CmsNewCarService.GetNewCarsSection()
</script>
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
    <title><%=_cogCmsNewCarsSection.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsNewCarsSection.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsNewCarsSection.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewCarsSection.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageTitle': 'New Car Landing'
    });
  </script>
    <style>
        html {
            table {
                margin-bottom: -1px !important;

                thead,
                tbody,
                tfoot,
                tr,
                td,
                th {
                    border-width: 1px !important;
                    border-color: #000 !important;
                }

                td,
                th {
                    padding: 0.5rem;
                    vertical-align: middle;
                }
            }
        }
    </style>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <bsk-page-hero-img title="<%=_cogCmsNewCarsSection.Title %>"
                body-text="">
            </bsk-page-hero-img>
            <section class="py-5 py-xl-7">
                <div class="container">
                    <%=_cogCmsNewCarsSection.Body %>
                </div>
            </section>
            <!-- start: page content -->
            <section class="py-5 py-xl-7 bg-light">
                <div class="container">
                    <% If _cogCmsNewCarsSection.Manufacturers.Any() Then %>
                    <!-- start: new car franchise -->
                    <div class="row">
                        <% For Each manufacturer In _cogCmsNewCarsSection.Manufacturers %>
                        <div class="col-12 mb-6">
                            <div class="d-flex flex-wrap align-items-center mb-6">
                                <img src="<%=manufacturer.ManufacturerLogo %>"
                                    height="50"
                                    class="img-fluid mb-3 col-auto me-6">
                                <div class="col">
                                    <h2 class="mb-2"><%=manufacturer.ManufacturerTitle %></h2>
                                    <p><%=manufacturer.ManufacturerSynopsis %></p>
                                    <a href="<%=manufacturer.ManufacturerUrl %>"
                                        class="btn btn-primary">View <%=manufacturer.ManufacturerTitle %> Cars</a>
                                </div>
                            </div>
                            <% Dim _cogCmsMake As CogCmsNewCarManufacturer = CmsNewCarService.GetNewCarManufacturer(manufacturer.ManufacturerTitle, "", True, True) %>
                            <table border="1"
                                class="table">
                                <tr>
                                    <th width="100">
                                        ListImage
                                    </th>
                                    <th width="250">
                                        ListTitle
                                    </th>
                                    <th width="250">
                                        ListSynopsis
                                    </th>
                                    <th width="200">
                                        ListPrice
                                    </th>
                                    <th width="250">
                                        TagsAsString
                                    </th>
                                    <th>
                                        Url
                                    </th>
                                    <th width="200">
                                        Link
                                    </th>
                                </tr>
                                <% For each vehicle In _cogCmsMake.Models
                                    Dim urlParts = vehicle.Url.Trim("/"c).Split("/"c)
                                    Dim rearrangedUrl = "/" & urlParts(1) & "/" & urlParts(0) & "/" & urlParts(2) & "/"
                                %>
                                <% Dim _cogCmsNewCars As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel(rearrangedUrl) %>
                                <tr>
                                    <td>
                                        <img src="<%=vehicle.ListImage%>"
                                            height="50">
                                    </td>
                                    <td>
                                        <%=vehicle.ListTitle%>
                                    </td>
                                    <td>
                                        <%=vehicle.ListSynopsis%>
                                    </td>
                                    <td>
                                        <%=vehicle.ListPrice%>
                                    </td>
                                    <td>
                                        <%=vehicle.TagsAsString%>
                                    </td>
                                    <td>
                                        <%=vehicle.Url%>
                                    </td>
                                    <td>
                                        <a href="<%=vehicle.Url%>"
                                            class="btn btn-primary btn-sm w-100">View <%=vehicle.ListTitle%></a>
                                    </td>
                                </tr>
                                <% If Not _cogCmsNewCars.IsRangePage Then %>
                                <% End If %>
                                <% If _cogCmsNewCars.IsRangePage Then %>
                                <tr>
                                    <td colspan="7">
                                        <table border="1"
                                            class="w-100 bg-white">
                                            <!-- List all vehicles in Range -->
                                            <% For each car In _cogCmsNewCars.ModelsWithinRange 
                                        Dim parts2() As String = car.Url.Trim("/"c).Split("/"c)
                                        Dim rearrangedUrl2 As String = "/" & parts2(1) & "/" & parts2(0) & "/" & parts2(2) & "/" & parts2(3) & "/"
                                    %>
                                            <% Dim _cogCmsNewCarModel As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel(rearrangedUrl2) %>
                                            <tr>
                                                <td width="100">
                                                    <%=vehicle.ListTitle%> Range
                                                </td>
                                                <td width="100">
                                                    <img src="<%=car.ListImage%>"
                                                        height="50">
                                                </td>
                                                <td width="250">
                                                    <%=car.ListTitle%>
                                                </td>
                                                <td width="250">
                                                    <%=car.ListSynopsis%>
                                                </td>
                                                <td width="200">
                                                    <%=car.ListPrice%>
                                                </td>
                                                <td width="250">
                                                    <%=car.TagsAsString%>
                                                </td>
                                                <td>
                                                    <%=car.Url%>
                                                </td>
                                                <td width="190">
                                                    <a href="<%=car.Url%>"
                                                        class="btn btn-primary btn-sm w-100">View <%=car.ListTitle%></a>
                                                </td>
                                            </tr>
                                            <% Next %>
                                        </table>
                                    </td>
                                </tr>
                                <%End If%>
                                <% Next %>
                            </table>
                        </div>
                        <% Next %>
                    </div>
                    <!-- end: new car franchise -->
                    <% End If %>
                </div>
            </section>
            <!-- end: page content -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>