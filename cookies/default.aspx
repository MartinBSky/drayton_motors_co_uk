<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Cookies")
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
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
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
      'pageType': 'Cookies'
    });

    window.bsk = {pageType: 'Cookies'}
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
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
        <main class="main"
            id="main">
            <bsk-page-hero-img title="<%=_cogCmsPageFolder.Title %>"
                img-src="<%=_cogCmsPageFolder.Image %>">
            </bsk-page-hero-img>
            <section class="py-5 py-xl-7">
                <% modifyAndRenderGrid(_cogCmsPageFolder.Grid) %>
            </section>
            <!-- start: cookie info -->
            <div class="section border_top">
                <div class="container">
                    <div class="row">
                        <div class="col-12">
                            <h2>Website cookie settings and information</h2>
                        </div>
                        <div class="col-12">
                            <div class="cookie-option">
                                <h3>Cookie notice text:</h3>
                                <p><%=CookieNoticeText.Text%></p>
                            </div>
                        </div>
                        <div class="col-12 col-lg-6">
                            <div class="cookie-option">
                                <h3>Essential cookie text:</h3>
                                <p><%=EssentialCookieText.Text%></p>
                            </div>
                        </div>
                        <div class="col-12 col-lg-6">
                            <div class="cookie-option">
                                <h3>Non-Essential cookie text:</h3>
                                <p><%=NonEssentialCookieText.Text%></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- end: cookie info -->
            <% If NonEssentialCookies.Active = False Then %>
            <div class="section border_top">
                <div class="container">
                    <div class="card border-danger mb-3">
                        <div class="card-header">
                            Non-essential cookies are disabled
                        </div>
                        <div class="card-body">
                            <h5>Disabling Non-Essential cookies has stopped this feature from working for you</h5>
                            <p>From disabled non-essential cookies we cannot show you this feature as it will store non-essential cookies on your machine.</p>
                            <% If AllowVisitorsToDisableNonEssentialCookies.Active Then %>
                            <h5>Do you want to enable non-essential cookies?</h5>
                            <p>If you'd like to view this content, please confirm you would like to enable non-essential cookies by clicking the checkbox below.</p>
                            <div class="form-check">
                                <input class="form-check-input"
                                    id="non-essential-cookies-inline"
                                    type="checkbox"
                                    <% If NonEssentialCookies.Active Then %>checked
                                    <% End If %> />
                                <label class="form-check-label"
                                    for="non-essential-cookies-inline">Enable non-essential cookies</label>
                            </div>
                            <% End If %>
                        </div>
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