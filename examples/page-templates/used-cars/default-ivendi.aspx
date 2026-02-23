<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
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
        <!--#include file="/inc/components/header.aspx" -->
        <!-- Use this string to create an if statement for exceptions to the capitalize class in H1, i.e. BMW -->
        <% Dim strVehicle As String = Trim(Replace(Replace(Request("COGManufacturer") & " " & Replace(Request("COGModel"), "%", ""), ",", ", "), "-1", "")) %>
        <main class="main"
            id="main">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <h1 class="text-capitalize">Your <%=Replace(Request.QueryString("COGManufacturer") & " " & Request.QueryString("COGModel") & " " & Request.QueryString("COGVersion"), "-1", "")%> Search Results</h1>
                        <% If COGDynamicRepeater_V1.GetCount = 0 Then %>
                        <p>Sorry, we have no vehicles in stock that currently match your search. Why not <a href="/advanced-search/">search again</a>?</p>
                        <% Else %>
                        <p>We have <strong>
                                <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsList"
                                    runat="server" />
                            </strong> vehicles in stock that match your search. Please click on a vehicle to view further details.</p>
                        <% End If %>
                    </div>
                </div>
            </div>
            <% If COGDynamicRepeater_V1.GetCount > 0 Then %>
            <!-- START: results -->
            <div class="results">
                <div class="container">
                    <div class="row no-gutters">
                        <div class="col-12 mb-5 d-flex align-items-center">
                            <p class="flex-fill">
                                <COG:COGDynamicPagerRange ID="DynamicPagerRangeTop"
                                    runat="server"
                                    StringFormat="Showing <strong>{0} to {1}</strong> of <strong>{2} vehicles</strong>" />
                            </p>
                            <div>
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
                        </div>
                        <aside class="col-12 col-lg-3">
                            <div class="results-controls results-controls_top">
                                <!--#include file="/inc/modules/finance/ivendi/ivendi-finance-controls.aspx" -->
                                <!--#include file="/inc/modules/search/refine-search.aspx" -->
                            </div>
                        </aside>
                        <div class="col-12 col-lg-9">
                            <div class="row_dynamicrepeater used-list grid-container"
                                id="used-list">
                                <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
                                    runat="server"
                                    DataType="UsedCarData"
                                    CarsPerPage="15"
                                    DynamicPagerID1="PagerBottom"
                                    DynamicPagerRangeID1="DynamicPagerRangeTop"
                                    Template="/COGTemplates/Vehicles/iVendiCarRepeat.ascx"
                                    ShowWebzation="True" />
                            </div>
                        </div>
                        <div class="results-controls results-controls_bottom">
                            <div class="results-controls__sort">
                                <label for="COGDynamicOrderResultsBottom_COGOrderBy">Sort by</label>
                                <COG:COGDynamicOrderResults_V1 ID="COGDynamicOrderResultsBottom"
                                    runat="server"
                                    CssClass="form-control" />
                            </div>
                            <div class="results-controls__per-page">
                                <label for="COGDynamicCarsPerPageBottom_COGCarsPerPage">Results</label>
                                <COG:COGDynamicCarsPerPage_V1 ID="COGDynamicCarsPerPageBottom"
                                    runat="server"
                                    CssClass="form-control" />
                            </div>
                            <div class="results-controls__toggle">
                                <a class="toggle toggle_list"
                                    title="List View"></a>
                                <a class="toggle toggle_grid"
                                    title="Grid View"></a>
                            </div>
                            <div class="results-controls__pagination">
                                <COG:COGDynamicPager_V2 id="PagerBottom"
                                    runat="server"
                                    showfirstandlast="true" />
                            </div>
                        </div>
                        <% If WZ_RE_APR.Text <> "0" And WZ_RE_APR.Text <> "" Then%>
                        <div class="row">
                            <div class="col-12">
                                <!--#include file="/inc/modules/finance/ivendi/ivendi-representative-example.aspx" -->
                            </div>
                        </div>
                        <% End If %>
                    </div>
                </div>
            </div>
            <% End If %>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>