<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
	ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Car Not Found")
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
			'pageType': 'Car Not Found'
		});

		window.bsk = {
			pageType: 'Car Not Found'
		}
	</script>
    <COG:CssBundle Files="/css/pages/car-not-found/style.css"
        runat="server" />
</head>

<body v-cloak
    class="page car-not-found">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <div class="container page-title text-center section-my-2"
                id="page-title">
                <h1 class="mb-4 lh-sm"><%=_cogCmsPageFolder.Title %></h1>
                <h3 class="fs-4 fw-normal pb-5">But the good news is we still have
                    <span class="fw-bold">
                        <% If Featured_Carousel.GetCount = 0 Then %>
                        <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults_2"
                            runat="server"
                            HardCodedQuery="COGIsReserved=False|True" />
                        <% Else %>
                        <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults"
                            runat="server" />
                        <% End If %>
                    </span>
                    <span class="make text-capitalize">other vehicles in stock</span>
                </h3>
            </div>
            <%
			If Featured_Carousel.GetCount = 0 Then
				YouMightLike.Visible = False
			End If
			%>
            <asp:Panel runat="server"
                ID="YouMightLike">
                <div class="container-lg slider-wrapper section-pb-2">
                    <div class="carousel">
                        <COG:COGDynamicRepeater_V1 id="Featured_Carousel"
                            ShowSimilar="True"
                            runat="server"
                            RandomizeResults="true"
                            carsperpage="12"
                            template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
                    </div>
                </div>
            </asp:Panel>
            <% If Featured_Carousel.GetCount = 0 Then %>
            <div class="container-lg slider-wrapper section-pb-2">
                <div class="carousel">
                    <COG:COGDynamicRepeater_V1 id="Featured_Carousel_2"
                        HardCodedQuery="COGIsReserved=False|True"
                        runat="server"
                        RandomizeResults="true"
                        carsperpage="12"
                        template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
                </div>
            </div>
            <% End If %>
            <div class="bg-image bg-continue-search mt-0 section-py-3 flex-c-col">
                <div class="container text-center position-relative">
                    <h2 class="mb-4 text-white">Continue your search</h2>
                    <a href="/used-cars/"
                        class="btn btn-primary btn-lg d-lg-none mt-3">View our stock</a>
                    <a href="/used-cars/"
                        class="btn btn-primary  d-none d-lg-inline-block mt-3">View our stock</a>
                </div>
            </div>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>