<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation - Thank you")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive" />
    <meta name="robots"
        content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
        window.dataLayer.push({
            'pageType': 'CAP Valuation - Thank You'
        });

        window.bsk = {
            pageType: 'CAP Valuation - Thank You'
        }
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
        <!--#include file="/inc/tracking/datalayer/datalayer-valuation-cap.aspx" -->
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main py-4"
            id="main">
            <COG:CarWebSessionTimeOutAction runat="server"
                DataFieldToCheck="VehicleRegNumber"
                RedirectTo="/valuation/cap-valuation/default.aspx" />
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <h1>Your instant valuation is complete</h1>
                        <p><strong>Prices shown as a guide only and are subject to a vehicle inspection. On completion
                                of the inspection we will provide a confirmed valuation for your car. This could be a
                                higher or lower value than the guide prices shown dependent upon vehicle condition and
                                maintenance history.</strong></p>
                    </div><!-- Col End -->
                </div><!-- Row End -->
            </div><!-- Container End -->
            <div class="container">
                <div class="row">
                    <div id="Step3"
                        runat="server">
                        <div class="row">
                            <div class="col-12 text-center">
                                <div class="progress-wrap valuation step3">
                                    <h3>Step Three Your Guide Price Valuation</h3>
                                    <div class="progress-bar">
                                        <div class="progress"><span></span></div>
                                    </div>
                                </div>
                                <div class="widget py-4">
                                    <div class="valuation-description">
                                        <h2>
                                            <COG:CarWebDataFieldLiteral runat="server"
                                                DataField="VehicleMake">
                                            </COG:CarWebDataFieldLiteral>
                                        </h2>
                                        <COG:CarWebDataFieldLiteral runat="server"
                                            DataField="VehicleModel">
                                        </COG:CarWebDataFieldLiteral>
                                        <COG:CarWebDataFieldLiteral runat="server"
                                            DataField="VehicleVersion">
                                        </COG:CarWebDataFieldLiteral>
                                        <COG:CarWebDataFieldLiteral runat="server"
                                            DataField="VehicleBodyType">
                                        </COG:CarWebDataFieldLiteral>
                                        <COG:CarWebDataFieldLiteral runat="server"
                                            DataField="VehicleFuelType">
                                        </COG:CarWebDataFieldLiteral>
                                        <br />
                                        <COG:CarWebDataFieldLiteral runat="server"
                                            DataField="VehicleYear">
                                        </COG:CarWebDataFieldLiteral>
                                    </div>
                                    <h3>Your Mileage:
                                        <COG:ValuationDataFieldLiteral runat="server"
                                            DataField="VehicleMileage" />
                                    </h3>
                                    <div class="cap-image">
                                        <COG:CarWebImage ID="cwi1"
                                            runat="server"
                                            CssClass="img-responsive center-block" />
                                    </div>
                                </div>
                                <h2>Your Valuations</h2>
                            </div><!-- Col End -->
                            <div class="col-12 col-sm-4 text-center">
                                <h2 class="step-3-title">Showroom <br>Condition</h2>
                                <img src="/assets/img/valuations/gold.png"
                                    alt="Clean Condition">
                                <p class="valuation-price">&pound;
                                    <COG:ValuationDataFieldLiteral runat="server"
                                        DataField="CleanValue" />
                                </p>
                                <a href="#showroom-condition"
                                    data-fancybox>
                                    <div class="btn btn-primary explain-condition">More Details</div>
                                </a>
                                <div style="display:none;">
                                    <div class="condition"
                                        id="showroom-condition">
                                        <p>All standard car valuations provided by <%=Website_Name.Text%> are based on
                                            their condition. <br />Your car valuation will be at this level if it's
                                            condition is deemed to be "excellent". In order to reach this specification,
                                            it has to meet the following criteria</p>
                                        <ul class="list">
                                            <li>Needs no reconditioning</li>
                                            <li>Paintwork is free from scratches, chips and dents</li>
                                            <li>Similarly the interior trim will need to be in unmarked condition</li>
                                            <li>Wheels and trims also need to be unmarked, and tyres a minimum of 6mm
                                                all round</li>
                                            <li>Original factory condition</li>
                                            <li>The vehicle will need a full service history and minimum of 6 months MOT
                                            </li>
                                            <li>Interior and exterior trim unmarked</li>
                                            <li>All documents present</li>
                                        </ul>
                                        <p>Please note, all prices are used as a guide only and vehicles are subject to
                                            appraisal.</p>
                                    </div>
                                </div>
                            </div><!-- Col End -->
                            <div class="col-12 col-sm-4 text-center">
                                <h2 class="step-3-title">Average <br>Condition</h2>
                                <img src="/assets/img/valuations/silver.png"
                                    alt="Average Condition" />
                                <p class="valuation-price">&pound;
                                    <COG:ValuationDataFieldLiteral runat="server"
                                        DataField="AverageValue" />
                                </p>
                                <a href="#average-condition"
                                    data-fancybox>
                                    <div class="btn btn-primary explain-condition">More Details</div>
                                </a>
                                <div style="display:none;">
                                    <div class="condition"
                                        id="average-condition">
                                        <p>All standard car valuations provided by <%=Website_Name.Text%> are based on
                                            their condition. <br />Vehicles in average condition will have to meet the
                                            following criteria</p>
                                        <ul class="list">
                                            <li>Has a service history and MOT certificate but will need some work done
                                                to bring it up to a suitable condition for sale</li>
                                            <li>Although the car will be sound mechanically, the wheels, paintwork or
                                                bodywork may need attention</li>
                                        </ul>
                                        <p>Please note, all prices are used as a guide only and vehicles are subject to
                                            appraisal.</p>
                                    </div>
                                </div>
                            </div><!-- Col End -->
                            <div class="col-12 col-sm-4 text-center">
                                <h2 class="step-3-title">Below Average Condition</h2>
                                <img src="/assets/img/valuations/bronze.png"
                                    alt="Below Average Condition">
                                <p class="valuation-price">&pound;
                                    <COG:ValuationDataFieldLiteral runat="server"
                                        DataField="BelowAverageValue" />
                                </p>
                                <a href="#poor-condition"
                                    data-fancybox>
                                    <div class="btn btn-primary explain-condition">More Details</div>
                                </a>
                                <div style="display:none;">
                                    <div class="condition"
                                        id="poor-condition">
                                        <p>All standard car valuations provided by <%=Website_Name.Text%> are based on
                                            their condition.&nbsp;<br /> Vehicles with the following would probably be
                                            considered to be below average and as a result a percentage would be
                                            deducted from its value.</p>
                                        <ul class="list">
                                            <li>Has poor service history or MOT certificate</li>
                                            <li>Work will need to be done on wheels, dents and paint work damage and the
                                                vehicle will need to be assessed.&nbsp;</li>
                                            <li>Bumpers and body panels may need to be replaced or re-sprayed.</li>
                                            <li>Mechanical issues are likely to be present.</li>
                                        </ul>
                                        <p>Please note, all prices are to be used as a guide only and vehicles are
                                            subject to appraisal.</p>
                                    </div>
                                </div>
                            </div><!-- Col End -->
                        </div>
                    </div><!-- Step 3 End -->
                </div><!-- Row End -->
            </div><!-- Container End -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>