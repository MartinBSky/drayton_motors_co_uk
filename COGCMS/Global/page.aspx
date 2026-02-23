<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  ' Template file used to display sub pages from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Pages.CogCmsPageModel.html '
  ' Example usage: '
%>
<script runat="server">
  ReadOnly _cogCmsPage As CogCmsPageModel = CmsPagesService.GetPage()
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
    <title><%=_cogCmsPage.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsPage.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If _cogCmsPage.Title.ToLower() = "all cogcms elements" Then %>
        <meta name="robots"
            content="noindex,nofollow,noimageindex,noydir,noarchive,nosnippet">
        <% Else %>
        <meta name="robots"
            content="index,follow,noodp,noydir">
        <% End If %>
        <% If String.IsNullOrEmpty(_cogCmsPage.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPage.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!-- Open Graph meta tags -->
        <meta property="og:site_name"
            content="<%=Website_Name.Text %>" />
        <meta property="og:title"
            content="<%=_cogCmsPage.Title%>" />
        <meta property="og:description"
            content="<%=_cogCmsPage.SeoInformation.MetaDescription %>" />
        <% If String.IsNullOrEmpty(_cogCmsPage.SeoInformation.CanonicalLink) Then %>
        <% Response.Write("<meta property=""og:url"" content=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + Server.HtmlEncode(Request.RawUrl.ToString()) + """ />") %>
        <% Else %>
        <% Response.Write("<meta property=""og:url"" content=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPage.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <meta property="og:image"
            content="<%=_cogCmsPage.PageForList.Image %>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <!-- /Open Graph meta tags -->
        <script>
      window.dataLayer = window.dataLayer || [];
      window.dataLayer.push({
        'pageType': 'Page - <%=_cogCmsPage.Title%>'
      });

      window.bsk = {pageType: 'CMS Page'}
    </script>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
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
      Dim pageType = _cogCmsPage.AutoEdgeFields.AutoEdgePageType

      If String.IsNullOrWhiteSpace(pageType) Then
          ParasolPage.CustomPageType = "CMS Page"
      Else
          If pageType.ToLower() = "custom" Then
              ParasolPage.CustomPageType = _cogCmsPage.AutoEdgeFields.AutoEdgeCustomPageType
          Else
              ParasolPage.DynamicPageType = _cogCmsPage.AutoEdgeFields.AutoEdgePageType
          End If
      End if

      ParasolPage.TrackEvent()
    %>
        <!--#include file="/inc/components/header.aspx" -->
        <% If _cogCmsPage.Folder = "Used Cars" Then %>
        <!--#include file="/COGCMS/Global/_PageTemplates/used-car-results.aspx" -->
        <% else %>
        <main class="main"
            id="main">
            <bsk-page-hero-img title="<%=_cogCmsPage.Title %>">
            </bsk-page-hero-img>
            <!-- start: page content -->
            <section class="section-pb-3">
                <% modifyAndRenderGrid(_cogCmsPage.Grid) %>
            </section>
            <!-- end: page content -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <% end if %>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>