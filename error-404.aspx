<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Error")
</script>
<%--
  Response.Status = "404 Page Not Found"
  Response.StatusCode = 404
--%>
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
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': 'Error - 404'
    });

    window.bsk = {pageType: 'Error - 404'}
  </script>
    <COG:CssBundle Files="/css/pages/err-page/v1.css"
        runat="server" />
</head>

<body v-cloak
    class="page err-page-v1">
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
        <!--#include file="/inc/components/header.aspx" -->
        <% Dim errTitle As String = "404" %>
        <main class="main"
            id="main">
            <section class="section-pb-3 pb-lg-0 bg-primary">
                <div class="container-xxl">
                    <div data-err-title="<%= errTitle %>"><% modifyAndRenderGrid(_cogCmsPageFolder.Grid) %></div>
                </div>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>