<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Example")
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
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageTitle': 'Page - <%=_cogCmsPageFolder.Title %>'
    });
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
            <section class="section page-header">
                <div class="page-header__content">
                    <h1 class="mb-0"><%=_cogCmsPageFolder.Title %></h1>
                </div>
            </section>
            <!-- start: page content -->
            <section class="section">
                <div class="container">
                    <% modifyAndRenderGrid(_cogCmsPageFolder.Grid) %>
                </div>
            </section>
            <!-- end: page content -->
            <% If _cogCmsPageFolder.SubPages.Any() Then %>
            <!-- start: sub pages -->
            <section class="section bg_secondary">
                <div class="container">
                    <div class="row">
                        <% For Each pageModel In _cogCmsPageFolder.SubPages %>
                        <!--#include file="/COGTemplates/COGCMS/PageModelForList.aspx" -->
                        <% Next %>
                    </div>
                </div>
            </section>
            <!-- end: sub pages -->
            <% End If %>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>