---
{
pageTitle : "Placeholder Contact Us",
}
---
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
    class="no-js"><!--<![endif]-->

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
        <link rel="stylesheet"
            href="/css/franchises/${data.global.franchise}.css">
    </asp:PlaceHolder>
    <script>
		window.dataLayer.push({
			'pageType': 'Contact Us'
		});

		window.bsk = {pageType: 'Contact Us'}

	</script>
</head>

<body class="page ${data.global.franchise}">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/${data.global.franchise.toLowerCase()}/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <div class="container">
                <h1 class="mb-3"><%=_cogCmsPageFolder.Title%></h1>
                <div class="row">
                    <div class="col-12 col-lg-7">
                        <section class="section">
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