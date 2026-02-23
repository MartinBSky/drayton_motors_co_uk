<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  ' Template file used to display new truck details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewTrucks.CogCmsNewTruckModel.html '
  ' Example usage: '
%>
<%@ Import Namespace="CogCms.ClientModels.NewTrucks" %>
<script runat="server">
  ReadOnly _cogCmsNewTruckModel As CogCmsNewTruckModel = CmsNewTruckService.GetNewTruckModel()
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
    <title><%=_cogCmsNewTruckModel.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsNewTruckModel.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsNewTruckModel.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewTruckModel.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!-- Open Graph meta tags -->
        <meta property="og:site_name"
            content="<%=Website_Name.Text%>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <meta property="og:title"
            content="<%=_cogCmsNewTruckModel.SeoInformation.MetaTitle%>" />
        <meta property="og:description"
            content="<%=_cogCmsNewTruckModel.SeoInformation.MetaDescription%>" />
        <meta property="og:image"
            content="<%=_cogCmsNewTruckModel.ModelForList.ListImage%>" />
        <meta property="og:image:type"
            content="image/jpeg" />
        <meta property="og:image:alt"
            content="<%=_cogCmsNewTruckModel.Title%>" />
        <!-- /Open Graph meta tags -->
        <!--include file="/inc/tracking/datalayer/datalayer-new-truck-details.aspx" -->
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/components/header.aspx" -->
        <!-- start: model page -->
        <main class="main mb-5"
            id="main">
            <!-- start: container -->
            <div class="container">
                <!-- start: title -->
                <h1 class="heading_title"><%=_cogCmsNewTruckModel.Title%></h1>
                <!-- end: title -->
                <% If not String.IsNullOrEmpty(_cogCmsNewTruckModel.SubTitle) %>
                <!-- start: subtitle -->
                <h2 class="heading_subtitle"><%=_cogCmsNewTruckModel.SubTitle%></h2>
                <!-- end: subtitle -->
                <% End If %>
                <!-- start: price -->
                <p>From £<%=_cogCmsNewTruckModel.Price%></p>
                <!-- end: price -->
                <% If _cogCmsNewTruckModel.Banners.Any() Then %>
                <!-- start: slider -->
                <div class="slider">
                    <% For Each banner In _cogCmsNewTruckModel.Banners %>
                    <div class="slider-item slider__slider-item">
                        <!--#include file="/COGTemplates/COGCMS/Banner.aspx" -->
                    </div>
                    <% Next %>
                </div>
                <!-- end: slider -->
                <% End If %>
                <% If _cogCmsNewTruckModel.MainImage <> "" Then %>
                <picture>
                    <source srcset="<%=_cogCmsNewTruckModel.MainImage%>?width=1180"
                        media="(min-width: 1200px)"
                        width="1180">
                    <source srcset="<%=_cogCmsNewTruckModel.MainImage%>?width=940"
                        media="(min-width: 992px)"
                        width="940">
                    <source srcset="<%=_cogCmsNewTruckModel.MainImage%>?width=696"
                        media="(min-width: 768px)"
                        width="696">
                    <img src="<%=_cogCmsNewTruckModel.MainImage%>?width=540"
                        alt="<%=_cogCmsNewTruckModel.Title%>" />
                </picture>
                <% End If %>
                <div class="row">
                    <% If not string.IsNullOrEmpty(_cogCmsNewTruckModel.ModelForList.MenuImage) Then %>
                    <!-- start: menu image -->
                    <div class="col-12 col-md-6">
                        <picture>
                            <source srcset="<%=_cogCmsNewTruckModel.ModelForList.MenuImage%>?width=600"
                                media="(min-width: 1200px)">
                            <source srcset="<%=_cogCmsNewTruckModel.ModelForList.MenuImage%>?width=480"
                                media="(min-width: 992px)">
                            <source srcset="<%=_cogCmsNewTruckModel.ModelForList.MenuImage%>?width=696"
                                media="(min-width: 768px)">
                            <img src="<%=_cogCmsNewTruckModel.ModelForList.MenuImage%>?width=540"
                                alt="<%=_cogCmsNewTruckModel.Title%>" />
                        </picture>
                    </div>
                    <!-- end: menu image -->
                    <% End If %>
                    <% If not string.IsNullOrEmpty(_cogCmsNewTruckModel.ModelForList.ListImage) Then %>
                    <!-- start: list image -->
                    <div class="col-12 col-md-6">
                        <picture>
                            <source srcset="<%=_cogCmsNewTruckModel.ModelForList.ListImage%>?width=600"
                                media="(min-width: 1200px)">
                            <source srcset="<%=_cogCmsNewTruckModel.ModelForList.ListImage%>?width=480"
                                media="(min-width: 992px)">
                            <source srcset="<%=_cogCmsNewTruckModel.ModelForList.ListImage%>?width=696"
                                media="(min-width: 768px)">
                            <img src="<%=_cogCmsNewTruckModel.ModelForList.ListImage%>?width=540"
                                alt="<%=_cogCmsNewTruckModel.Title%>" />
                        </picture>
                    </div>
                    <!-- end: list image -->
                    <% End If %>
                </div>
                <!-- start: model body content -->
                <%=_cogCmsNewTruckModel.Body%>
                <!-- end: model body content -->
                <!-- start: call to actions -->
                <ul>
                    <li><a href="/contact-us/?Make=<%=_cogCmsNewTruckModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewTruckModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Van&amp;Enquiry_Type=New%20Van%20Enquiry"
                            class="btn btn-primary gtm-track--btn_email">Email Enquiry</a></li>
                    <li><a href="/contact-us/?Make=<%=_cogCmsNewTruckModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewTruckModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Van&amp;Enquiry_Type=Test%20Drive%20Request"
                            class="btn btn-secondary gtm-track--btn_testdrive">Book a test drive</a></li>
                    <li><a href="/valuation/?Interest=<%=_cogCmsNewTruckModel.DataManufacturer.Replace(" ","%20")%>%20<%=_cogCmsNewTruckModel.DataModel.Replace(" ","%20")%>"
                            class="btn btn-secondary gtm-track--btn_valuation">Value my van</a></li>
                    <li><a href="/contact-us/?Make=<%=_cogCmsNewTruckModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewTruckModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Van&amp;Enquiry_Type=Finance%20Enquiry"
                            class="btn btn-secondary gtm-track--btn_finance">Finance Enquiry</a></li>
                    <% If not String.IsNullOrEmpty(_cogCmsNewTruckModel.BrochureUrl) %>
                    <!-- start: brochure -->
                    <li><a href="<%=_cogCmsNewTruckModel.BrochureUrl %>"
                            target="_blank"
                            class="btn btn-primary"
                            title="<%=_cogCmsNewTruckModel.Title%> brochure"><i class="fa-solid fa-download"></i>Download brochure</a></li>
                    <!-- end: brochure -->
                    <% End If %>
                </ul>
                <!-- end: call to actions -->
                <!-- start: enhanced data -->
                <div class="section enhanced-data">
                    <div class="container">
                        <div class="row">
                            <!-- start: mpg -->
                            <div class="col-12 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-road"></i>
                                    <h4>MPG</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataMpg) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataMpg %> mpg</p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- end: mpg -->
                            <!-- start: CO2 -->
                            <div class="col-6 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-leaf"></i>
                                    <h4>CO2 (g/km)</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataCarbonEmissions) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataCarbonEmissions %> g/km</p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- end: CO2 -->
                            <!-- start: Engine -->
                            <div class="col-6 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-engine"></i>
                                    <h4>Engine</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataEngineSizeInLitres) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataEngineSizeInLitres %> Litres</p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- end: Engine -->
                            <!-- start: Road Tax -->
                            <div class="col-6 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-traffic-light"></i>
                                    <h4>Road Tax</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataRoadTax) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataRoadTax %></p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- End: Road Tax -->
                            <!-- start: Top Speed -->
                            <div class="col-6 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-gauge-simple-max"></i>
                                    <h4>Top Speed</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataTopSpeed) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataTopSpeed %> mph</p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- end: Top Speed -->
                            <!-- start: Acceleration -->
                            <div class="col-6 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-gauge-circle-bolt"></i>
                                    <h4>Acceleration 0-60</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataAcceleration0to60) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataAcceleration0to60 %> seconds</p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- end: Acceleration -->
                            <!-- start: Doors -->
                            <div class="col-6 col-md-6 col-lg-3">
                                <div class="enhanced-data__item">
                                    <i class="fa-solid fa-door-open"></i>
                                    <h4>Doors</h4>
                                    <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.DataDoors) Then %>
                                    <p><%=_cogCmsNewTruckModel.DataDoors %> doors</p>
                                    <% else %>
                                    <p>-</p>
                                    <% End If %>
                                </div>
                            </div>
                            <!-- end: Doors -->
                        </div>
                    </div>
                </div>
                <!-- end: enhanced data -->
                <% If _cogCmsNewTruckModel.Specification.Any() %>
                <hr />
                <!-- start: specification -->
                <section>
                    <h2>CMS Specification</h2>
                    <ul class="vehicle-spec-list">
                        <% For Each specItem In _cogCmsNewTruckModel.Specification %>
                        <li class="vehicle-spec-list__item">
                            <%=specItem%>
                        </li>
                        <% Next %>
                    </ul>
                </section>
                <!-- end: specification -->
                <% End If %>
                <% If not String.IsNullOrEmpty(_cogCmsNewTruckModel.VideoUrl) %>
                <hr />
                <!-- start: video -->
                <section>
                    <h2>Video</h2>
                    <div class="embed-responsive embed-responsive-16by9">
                        <iframe data-src="<%=_cogCmsNewTruckModel.VideoUrl %>&amp;rel=0&amp;showinfo=0&amp;enablejsapi=1"
                            class="embed-responsive-item lazyload"
                            allow="autoplay; encrypted-media"
                            allowfullscreen=""
                            title="<%=_cogCmsNewTruckModel.Title%> video"></iframe>
                    </div>
                </section>
                <!-- end: video -->
                <% End If %>
                <% If _cogCmsNewTruckModel.TechnicalData.Any() %>
                <hr />
                <!-- start: technical details (COGCMS) -->
                <h2 class="heading_subtitle">CMS Technical Details</h2>
                <table>
                    <% For Each technicalDataItem In _cogCmsNewTruckModel.TechnicalData %>
                    <tr>
                        <th><%=technicalDataItem.Label%></th>
                        <td><%=technicalDataItem.Value%></td>
                    </tr>
                    <% Next %>
                </table>
                <!-- end: technical details (COGCMS) -->
                <% End If %>
                <% If _cogCmsNewTruckModel.Gallery.Any() %>
                <hr />
                <!-- start: gallery -->
                <section class="gallery"
                    id="gallery">
                    <h2 class="heading_subtitle">Gallery</h2>
                    <% For Each galleryImage In _cogCmsNewTruckModel.Gallery %>
                    <div class="gallery__item">
                        <picture>
                            <source srcset="<%=galleryImage%>?width=600&amp;height=400&amp;scale=both&amp;mode=crop"
                                media="(min-width: 1200px)"
                                width="600"
                                height="400">
                            <source srcset="<%=galleryImage%>?width=480&amp;height=320&amp;scale=both&amp;mode=crop"
                                media="(min-width: 992px)"
                                width="480"
                                height="320">
                            <source srcset="<%=galleryImage%>?width=696&amp;height=464&amp;scale=both&amp;mode=crop"
                                media="(min-width: 768px)"
                                width="696"
                                height="464">
                            <img src="<%=galleryImage%>?width=540&amp;height=360&amp;scale=both&amp;mode=crop"
                                alt="<%=_cogCmsNewTruckModel.Title%>" />
                        </picture>
                    </div>
                    <% Next %>
                </section>
                <!-- end: gallery -->
                <% End If %>
                <% If not String.IsNullOrEmpty(_cogCmsNewTruckModel.Reviews) %>
                <hr />
                <!-- start: reviews -->
                <section>
                    <h2 class="heading_subtitle">Reviews</h2>
                    <%=_cogCmsNewTruckModel.Reviews %>
                </section>
                <!-- end: reviews -->
                <hr />
                <% end if %>
                <!-- start: grid -->
                <% modifyAndRenderGrid(_cogCmsNewTruckModel.Grid) %>
                <!-- end: grid -->
                <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.OffersTitle1) Then %>
                <hr />
                <!-- start: offer title 1 -->
                <h2 class="heading_subtitle"><%=_cogCmsNewTruckModel.OffersTitle1 %></h2>
                <!-- end: offer title 1 -->
                <% End If %>
                <% If _cogCmsNewTruckModel.Offers.Any() %>
                <hr />
                <!-- start: offer pages (1) -->
                <section>
                    <h2 class="heading_subtitle">Offer Pages</h2>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.Offers %>
                        <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: offer pages (1) -->
                <% End If %>
                <% If _cogCmsNewTruckModel.OffersInline.Any() %>
                <hr />
                <!-- start: inline offers (1) -->
                <section>
                    <h2 class="heading_subtitle">Inline offers</h2>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.OffersInline %>
                        <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: inline offers (1) -->
                <% End If %>
                <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.OffersTitle2) %>
                <hr />
                <!-- start: offer title 2 -->
                <h2 class="heading_subtitle"><%=_cogCmsNewTruckModel.OffersTitle2 %></h2>
                <!-- end: offer title 2 -->
                <% End If %>
                <% If _cogCmsNewTruckModel.Offers2.Any() %>
                <hr />
                <!-- start: offer pages (2) -->
                <section>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.Offers2 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: offer pages (2) -->
                <% End If %>
                <% If _cogCmsNewTruckModel.OffersInline2.Any() %>
                <hr />
                <!-- start: inline offers (2) -->
                <section>
                    <h2 class="heading_subtitle">Inline offers</h2>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.OffersInline2 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: inline offers (2) -->
                <% End If %>
                <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.OffersTitle3) Then %>
                <hr />
                <!-- start: offer title 3 -->
                <h2 class="heading_subtitle"><%=_cogCmsNewTruckModel.OffersTitle3 %></h2>
                <!-- end: offer title 3 -->
                <% End If %>
                <% If _cogCmsNewTruckModel.Offers3.Any() %>
                <hr />
                <!-- start: offer pages (3) -->
                <section>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.Offers3 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: offer pages (3) -->
                <% End If %>
                <% If _cogCmsNewTruckModel.OffersInline3.Any() %>
                <hr />
                <!-- start: inline offers (3) -->
                <section>
                    <h2 class="heading_subtitle">Inline offers</h2>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.OffersInline3 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: inline offers (3) -->
                <% End If %>
                <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.OffersTitle4) Then %>
                <hr />
                <!-- start: offer title 4 -->
                <h2 class="heading_subtitle"><%=_cogCmsNewTruckModel.OffersTitle4 %></h2>
                <!-- end: offer title 4 -->
                <% End If %>
                <% If _cogCmsNewTruckModel.Offers4.Any() %>
                <hr />
                <!-- start: offer pages (4) -->
                <section>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.Offers4 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: offer pages (4) -->
                <% End If %>
                <% If _cogCmsNewTruckModel.OffersInline4.Any() %>
                <hr />
                <!-- start: inline offers (4) -->
                <section>
                    <h2 class="heading_subtitle">Inline offers</h2>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.OffersInline4 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: inline offers (4) -->
                <% End If %>
                <% If Not String.IsNullOrEmpty(_cogCmsNewTruckModel.OffersTitle5) Then %>
                <hr />
                <!-- start: offer title 5 -->
                <h2 class="heading_subtitle"><%=_cogCmsNewTruckModel.OffersTitle5 %></h2>
                <!-- end: offer title 5 -->
                <% End If %>
                <% If _cogCmsNewTruckModel.Offers5.Any() %>
                <hr />
                <!-- start: offer pages (5) -->
                <section>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.Offers5 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: offer pages (5) -->
                <% End If %>
                <% If _cogCmsNewTruckModel.OffersInline5.Any() %>
                <hr />
                <!-- start: inline offers (5) -->
                <section>
                    <h2 class="heading_subtitle">Inline offers</h2>
                    <div class="row">
                        <% For each offer In _cogCmsNewTruckModel.OffersInline5 %>
                        <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
                        <% Next %>
                    </div>
                </section>
                <!-- end: inline offers (5) -->
                <% End If %>
            </div>
            <!-- end: container -->
        </main>
        <!-- end: model page -->
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <!--<div style="display: none;">
    <div id="blueskybox"><a href="#"><img src="img/offers/dummy-offer.png" width="940" alt="A Dummy Offer Image"></a></div>
  </div>-->
</body>

</html>