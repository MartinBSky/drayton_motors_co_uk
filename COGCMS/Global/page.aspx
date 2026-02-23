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
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsPage.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsPage.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta charset="utf-8">

  <asp:PlaceHolder runat="server"> 
    <% If _cogCmsPage.Title.ToLower() = "all cogcms elements" Then %>
      <meta name="robots" content="noindex,nofollow,noimageindex,noydir,noarchive,nosnippet">
    <% Else %>
      <meta name="robots" content="index,follow,noodp,noydir">
    <% End If %>

    <% If String.IsNullOrEmpty(_cogCmsPage.SeoInformation.CanonicalLink) Then %>
      <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPage.SeoInformation.CanonicalLink + """ />") %>
    <% End If  %>

    <script>
      window.dataLayer = window.dataLayer || [];
      window.dataLayer.push({
        'pageType': 'Page - <%=_cogCmsPage.Title%>' 
      });

      window.bsk = {pageType: 'Page'}
    </script>

    <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main mb-5" id="main">

      <% If _cogCmsPage.Folder = "Used car results" Then %>

        <!--#include file="/COGCMS/Global/_PageTemplates/used-car-results/default.aspx" -->

      <% Else %>

        <section class="section">
          <div class="container">
            <div class="row">
              <div class="col-12">
                <h1><%=_cogCmsPage.Title%></h1>
                <% If Not String.IsNullOrEmpty(_cogCmsPage.PageForList.Synopsis) Then %>
                  <p><%=_cogCmsPage.PageForList.Synopsis %></p>
                <% End If %>
              </div>
            </div>
          </div>
        </section>

        <% 
        If Not String.IsNullOrEmpty(_cogCmsPage.Grid) Then
          Response.Write(_cogCmsPage.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
        End If
        %>

      <% End If %>

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

</body>
</html>
