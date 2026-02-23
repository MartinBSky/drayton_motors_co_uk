<%
Dim currentdealer = _cogCmsPage.DataPointFields.Manufacturer
Dim currentModel = _cogCmsPage.DataPointFields.Model
MakeField.InitialValue = currentdealer
ModelField.InitialValue = currentModel
MakeField.DoDBField()
ModelField.DoDBField()
%>
<div class="py-5 bg-light mb-3 mb-lg-4">
    <div class="container">
        <div class="row row align-items-sm-center">
            <div class="col-12 col-md-6">
                <h1 class="h4 mb-0 text-capitalize"><%= _cogCmsPage.Title %></h1>
            </div>
            <div class="col-12 col-md-6">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb breadcrumb-no-gutter justify-content-md-end mb-0">
                        <li class="breadcrumb-item"><a href="/">Home</a></li>
                        <li class="breadcrumb-item"><a href="/used-cars/">Used Cars</a></li>
                        <li class="breadcrumb-item active"
                            aria-current="page"><%= _cogCmsPage.Title %></li>
                    </ol>
                </nav>
            </div>
        </div>
    </div>
</div>
<main class="main"
    id="main">
    <% 
                ' Apply query string to COGDynamicRepeater_V1 control
                COGDynamicRepeater_V1.HardCodedQueryWithQueryString = pageHelper.RepeaterQueryString
                COGDynamicRepeater_V1.LoadUsedCarData()
                If COGDynamicRepeater_V1.GetCount > 0 Then 
            %>
    <COG:CogCmsPageVehicleResultsHelper id="pageHelper"
        runat="server" />
    <div class="container results-container">
        <div class="row no-gutters">
            <div class="col-12 mb-3 mb-lg-4 d-flex align-items-center">
                <p class="flex-fill mb-0">
                    <COG:COGDynamicPagerRange ID="DynamicPagerRangeTop"
                        runat="server"
                        StringFormat="Showing <strong>{0} to {1}</strong> of <strong>{2} vehicles</strong>" />
                </p>
                <bsk-ucr-list-grid-toggle class="pb-0"></bsk-ucr-list-grid-toggle>
            </div>
            <div class="col-12 col-lg-4 col-xxl-3">
                <aside class="results-filter">
                    <!--#include file="/inc/modules/search/refine-search.aspx" -->
                </aside>
            </div>
            <div class="col-12 col-lg-8 col-xxl-9">
                <bsk-ucr-grid list-transition="false">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="15"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
                </bsk-ucr-grid>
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
    <% If COGDynamicRepeater_V1.GetCount = 0 Then %>
    <p>Sorry, we have no vehicles in stock that currently match your search. Why not <a href="/advanced-search/">search again</a>?</p>
    <% End If %>
</main>
<script>
            /*This bit fixes the issue where if Make is preselected, the first Model selection made by user after page load is cleared out*/
            var preselectedMakeValue = $("#MakeField_DD").val();
            var preselectedModelValue = $("#ModelField_DD").val();
            $("#MakeField_DD").val(preselectedMakeValue).change();
            setTimeout(updateModelDropdown, 1000);
            function updateModelDropdown() {
              if (preselectedModelValue) {
                $("#ModelField_DD").val(preselectedModelValue).change();
              }
            }
          </script>