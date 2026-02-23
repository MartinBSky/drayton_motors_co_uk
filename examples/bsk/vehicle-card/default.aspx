<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsHomeBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(56008)
  ReadOnly _cogCmsHomeLightboxBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(53717)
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

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge">
    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">
    <title>Bluesky Elements</title>
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsHomePage.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsHomePage.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">Vehicle Card Variations</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Page demoing vehicle card component variations in various combintations for quick
                        starting points on build.</p>
                </div>
                <div class="col-lg-6 mx-auto">
                    <bsk-shortlist-global-heart child-class="text-white"></bsk-shortlist-global-heart>
                </div>
            </div>
        </section>
        <section class="container">
            <div class="row row-cols-md-2 row-cols-lg-3 row-cols-xxl-4">
                <bsk-remove-repeater-div class="mb-4">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="1"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="./vehicle-card-one/CarRepeat.ascx" />
                </bsk-remove-repeater-div>
                <bsk-remove-repeater-div class="mb-4">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V2"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="1"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="./vehicle-card-two/CarRepeat.ascx" />
                </bsk-remove-repeater-div>
                <bsk-remove-repeater-div class="mb-4">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V3"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="1"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="./vehicle-card-three/CarRepeat.ascx" />
                </bsk-remove-repeater-div>
                <bsk-remove-repeater-div class="mb-4">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V4"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="1"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="./vehicle-card-four/CarRepeat.ascx" />
                </bsk-remove-repeater-div>
                <bsk-remove-repeater-div class="mb-4">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V5"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="1"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="./vehicle-card-five/CarRepeat.ascx" />
                </bsk-remove-repeater-div>
                <bsk-remove-repeater-div class="mb-4">
                    <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V6"
                        runat="server"
                        DataType="UsedCarData"
                        CarsPerPage="1"
                        DynamicPagerID1="PagerBottom"
                        DynamicPagerRangeID1="DynamicPagerRangeTop"
                        Template="./vehicle-card-six/CarRepeat.ascx" />
                </bsk-remove-repeater-div>
            </div>
        </section>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>