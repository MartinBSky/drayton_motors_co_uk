<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
	ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Contact Us")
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
			'pageType': 'Contact Us'
		});

		window.bsk = {
			pageType: 'Contact Us'
		}
	</script>
    <!-- Flatpickr **delete if not required** 
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">-->
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main text-white"
            id="main"
            style="background-color: var(--bs-indigo);">
            <bsk-page-hero-img is="lg"
                opacity="1"
                img-src-mob="https://cogcms.co.uk/media/p0hlcoco/contact-us-hero-mob-compressed.jpg"
                img-src="https://cogcms.co.uk/media/o50jf2c2/contact-us-hero-compressed.jpg"
                hero-height="50vh"
                class="d-block">
            </bsk-page-hero-img>
            <div class="container py-2 py-lg-5">
                <div class="row">
                    <div class="col-12 col-lg-10 offset-lg-1">
                        <section class="section text-center text-lg-start px-3 px-md-5 px-lg-0">
                            <h1 class="mb-3"><%=_cogCmsPageFolder.Title%></h1>
                            <% modifyAndRenderGrid(_cogCmsPageFolder.Grid) %>
                            <!--#include file="/inc/forms/contact.aspx" -->
                        </section>
                    </div>
                    <div class="col-12 col-lg-5">
                        <section class="section contact-us__dealers">
                            <COG:COGDealerRepeater_V2 ID="DealerLocation"
                                runat="server"
                                Template="/COGTemplates/Dealer/DealerLocationRepeater.ascx"
                                LoadOnPostBack="True"
                                DealersToInclude="8630" />
                        </section>
                    </div>
                </div>
            </div>
            <section class="bg-white text-dark py-5">
                <div class="container">
                    <h2 class="fw-bold mb-4 w-100 text-center">Our locations</h2>
                    <bsk-dealership-card-group>
                        <span slot="cards">
                            <COG:COGDealerRepeater_V2 ID="FindUsRepeater"
                                runat="server"
                                Template="/COGTemplates/Dealer/FindUsRepeater.ascx" />
                        </span>
                    </bsk-dealership-card-group>
                </div>
            </section>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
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