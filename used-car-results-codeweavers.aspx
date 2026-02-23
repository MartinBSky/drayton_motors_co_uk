<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Used Car (Manufacturer)(Model)(Version)###(Page)</title>
  <meta name="description" content="(Manufacturer)(Model)(Version)(BodyType)(Doors)(FuelType)(Transmission)###(Page)">
  <meta name="keywords" content="(Manufacturer)(Model)(Version)(BodyType)(Doors)(FuelType)(Transmission)###(Page)">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
    <!--#include file="/inc/tracking/datalayer/datalayer-used-search.aspx" -->
  </asp:PlaceHolder>
</head>

<body class="page page_used-car-results">
  <form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <!-- Use this string to create an if statement for exceptions to the capitalize class in H1, i.e. BMW -->
    <% Dim strVehicle As String = Trim(Replace(Replace(Request("COGManufacturer") & " " & Replace(Request("COGModel"), "%", ""), ",", ", "), "-1", "")) %>

    <main class="main page__main" id="main">

      <div class="container">
        <div class="row">
          <div class="col">
            <h1 class="text-capitalize">Your <%=Replace(Request.QueryString("COGManufacturer") & " " & Request.QueryString("COGModel") & " " & Request.QueryString("COGVersion"), "-1", "")%>  Search Results</h1>
            <% If COGDynamicRepeater_V1.GetCount = 0 Then %>
              <p>Sorry, we have no vehicles in stock that currently match your search. Why not <a href="/advanced-search">search again</a>?</p>
            <% Else %>
              <p>We have <strong><COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsList" runat="server" /></strong> vehicles in stock that match your search. Please click on a vehicle to view further details.</p>
            <% End If %>
          </div>
        </div>
      </div><!-- Container End -->

      <% If COGDynamicRepeater_V1.GetCount > 0 Then %>
      <!-- START: results -->
      <div class="results">

        <div class="container">

          <!-- START: finance controls -->
          <div class="row">
              <div class="col">
                   <!--#include file="/inc/modules/finance/codeweavers/codeweavers-finance-controls.aspx" -->
              </div><!-- Col End -->
          </div><!-- Row End -->
          <!-- END: finance controls -->

          <!-- START: results-controls_top -->
          <div class="results-controls results-controls_top">
            <div class="results-controls__sort">
              <label for="COGDynamicOrderResultsTop_COGOrderBy">Sort by</label>
              <COG:COGDynamicOrderResults_V1 ID="COGDynamicOrderResultsTop" runat="server" CssClass="form-control" />
            </div>
            <div class="results-controls__per-page">
              <label for="COGDynamicCarsPerPageTop_COGCarsPerPage">Results</label>
              <COG:COGDynamicCarsPerPage_V1 ID="COGDynamicCarsPerPageTop" runat="server" CssClass="form-control" />
            </div>
            <div class="results-controls__toggle">
              <a class="toggle toggle_list" title="List View"></a>
              <a class="toggle toggle_grid" title="Grid View"></a>
            </div>
            <div class="results-controls__range">
              <COG:COGDynamicPagerRange ID="DynamicPagerRangeTop" runat="server" StringFormat="Showing <strong>{0} to {1}</strong> of <strong>{2} vehicles</strong>" />
            </div>
          </div>
          <!-- END: results-controls_top -->

          <!-- START: used-list -->
          <div class="row used-list" id="used-list">
            <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1" runat="server" DataType="UsedCarData" CarsPerPage="15" DynamicPagerID1="PagerBottom" DynamicPagerRangeID1="DynamicPagerRangeTop" Template="/COGTemplates/Vehicles/CodeweaversCarRepeat.ascx" ShowWebzation="True" />
          </div>
          <!-- END: used-list -->

          <!-- START: results-controls_bottom -->
          <div class="results-controls results-controls_bottom">
            <div class="results-controls__sort">
              <label for="COGDynamicOrderResultsBottom_COGOrderBy">Sort by</label>
              <COG:COGDynamicOrderResults_V1 ID="COGDynamicOrderResultsBottom" runat="server" CssClass="form-control" />
            </div>
            <div class="results-controls__per-page">
              <label for="COGDynamicCarsPerPageBottom_COGCarsPerPage">Results</label>
              <COG:COGDynamicCarsPerPage_V1 ID="COGDynamicCarsPerPageBottom" runat="server" CssClass="form-control" />
            </div>
            <div class="results-controls__toggle">
              <a class="toggle toggle_list" title="List View"></a>
              <a class="toggle toggle_grid" title="Grid View"></a>
            </div>
            <div class="results-controls__pagination">
              <COG:COGDynamicPager_V2 id="PagerBottom" runat="server" showfirstandlast="true" />
            </div>
          </div>
          <!-- END: results-controls_bottom -->

          <% If CW_RE_ProductType.Text <> "~" And CW_RE_ProductType.Text <> "" Then %>
          <!-- START: representative example -->
          <div class="row">
            <div class="col-12">
              <!--#include file="/inc/modules/finance/codeweavers/codeweavers-representative-example.aspx" -->
            </div><!-- Col End -->
          </div><!-- Row End -->
          <!-- END: representative example -->
          <% End If %>

        </div><!-- Container End -->

      </div>
      <!-- END: results -->
      <% End If %>

      <div class="container">
        <div class="row">
          <div class="col">
            <!--#include file="/inc/modules/search/speedy-search.aspx" -->
          </div>
        </div>
      </div><!-- Container End -->

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script src="/js/used-car-results.js"></script>
</body>
</html>