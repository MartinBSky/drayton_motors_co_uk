<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Used car results")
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
    <title>Used Car (Manufacturer)(Model)(Version)(Page)</title>
    <meta name="description"
        content="(Manufacturer)(Model)(Version)(BodyType)(Doors)(FuelType)(Transmission)(Page)">
    <meta name="keywords"
        content="(Manufacturer)(Model)(Version)(BodyType)(Doors)(FuelType)(Transmission)(Page)">
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
        <!--#include file="/inc/tracking/datalayer/datalayer-used-search.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.bsk = { pageType: "Used Car Results" }
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:ParasolPage ID="ParasolPage"
            runat="server"
            DynamicLoad="True"
            PageType="Custom" />
        <%
      Dim pageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType

      If String.IsNullOrWhiteSpace(pageType) Then
          ParasolPage.CustomPageType = "CMS Page"
      Else
          If pageType.ToLower() = "custom" Then
              ParasolPage.CustomPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgeCustomPageType
          Else
              ParasolPage.DynamicPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType
          End If
      End if

      ParasolPage.TrackEvent()
    %>
        <!--#include file="/inc/components/header.aspx" -->
        <!-- Use this string to create an if statement for exceptions to the capitalize class in H1, i.e. BMW -->
        <% Dim strVehicle As String = Trim(Replace(Replace(Request("COGManufacturer") & " " & Replace(Request("COGModel"), "%", ""), ",", ", "), "-1", "")) %>
        <div class="py-5 bg-light mb-2">
            <div class="container">
                <div class="row row align-items-sm-center">
                    <div class="col-12 col-md-6">
                        <h1 class="h4 mb-0 text-capitalize">Your <%=Replace(Request.QueryString("COGManufacturer") & " " & Request.QueryString("COGModel") & " " & Request.QueryString("COGVersion"), "-1", "")%> Search Results</h1>
                    </div>
                    <div class="col-12 col-md-6">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb breadcrumb-no-gutter justify-content-md-end mb-0">
                                <li class="breadcrumb-item"><a href="/">Home</a></li>
                                <li class="breadcrumb-item"><a href="/used-cars/">Used Cars</a></li>
                                <li class="breadcrumb-item active"
                                    aria-current="page"><%= _cogCmsPageFolder.Title %></li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
        <main class="main"
            id="main">
            <% If COGDynamicRepeater_V1.GetCount > 0 Then %>
            <div class="container results-container">
                <div class="row no-gutters">
                    <div class="col-12 mb-5 d-flex align-items-center">
                        <p class="flex-fill">
                            <COG:COGDynamicPagerRange ID="DynamicPagerRangeTop"
                                runat="server"
                                StringFormat="Showing <strong>{0} to {1}</strong> of <strong>{2} vehicles</strong>" />
                        </p>
                        <ul class="nav nav-segment toggler"
                            data-grid-toggle-for="#used-list">
                            <li class="list-inline-item">
                                <a class="nav-link active"
                                    title="Grid View"
                                    data-grid-toggle-value="grid">
                                    <i class="fa-solid fa-table-cells-large"></i>
                                </a>
                            </li>
                            <li class="list-inline-item">
                                <a class="nav-link"
                                    title="List View"
                                    data-grid-toggle-value="list">
                                    <i class="fa-solid fa-table-list"></i>
                                </a>
                            </li>
                        </ul>
                    </div>
                    <div class="col-12 col-md-3">
                        <aside class="results-filter">
                            <!--#include file="/inc/modules/finance/codeweavers/codeweavers-finance-controls.aspx" -->
                        </aside>
                    </div>
                    <div class="col-12 col-md-9">
                        <div class="row_dynamicrepeater used-list grid-container"
                            id="used-list">
                            <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
                                runat="server"
                                DataType="UsedCarData"
                                CarsPerPage="15"
                                DynamicPagerID1="PagerBottom"
                                DynamicPagerRangeID1="DynamicPagerRangeTop"
                                Template="/COGTemplates/Vehicles/CodeweaversCarRepeat.ascx"
                                ShowCodeWeaver="True" />
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="results">
                            <div class="results-controls results-controls__bottom">
                                <div class="results-controls__pagination">
                                    <COG:COGDynamicPager_V2 id="PagerBottom"
                                        runat="server"
                                        showfirstandlast="true" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <% End If %>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>