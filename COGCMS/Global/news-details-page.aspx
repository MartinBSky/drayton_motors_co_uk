<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<%
  ' Template file used to display news details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.News.CogCmsNewsItem.html '
  ' Example usage: '
%>

<script runat="server">
  ReadOnly _cogCmsNewsItem As CogCmsNewsItem = CmsNewsService.GetNewsItem()
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsNewsItem.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsNewsItem.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <% If String.IsNullOrEmpty(_cogCmsNewsItem.SeoInformation.CanonicalLink) Then %>
      <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewsItem.SeoInformation.CanonicalLink + """ />") %>
    <% End If  %>

    <!-- Open Graph meta tags -->
    <meta property="og:site_name" content="<%=Website_Name.Text%>" />
    <meta property="og:type" content="article" />
    <meta property="og:locale" content="en_GB" />
    <meta property="og:title" content="<%=_cogCmsNewsItem.Title%>" />
    <meta property="og:description" content="<%=_cogCmsNewsItem.Synopsis%>" />
    <meta property="og:image" content="<%=_cogCmsNewsItem.Image%>" />
    <!-- /Open Graph meta tags -->

    <script>
      window.dataLayer = window.dataLayer || [];
      window.dataLayer.push({
        'pageType': 'News details page - <%=_cogCmsNewsItem.Title%>' 
      });

      window.bsk = {pageType: 'News details page - <%=_cogCmsNewsItem.Title%>'}
    </script>

    <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>
</head>

<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <main class="main mb-5" id="main">      

      <!-- start: page content -->
      <section class="section">
        <div class="container"> 
          <div class="row">
            <div class="col-12">

              <!-- start: title -->
              <h1><%=_cogCmsNewsItem.Title%></h1>
              <!-- end: title -->

              <!-- start: synopsis -->
              <p><%=_cogCmsNewsItem.Synopsis%></p>
              <!-- end: synopsis -->

              <!-- start: tags as string -->
              <p><%=_cogCmsNewsItem.TagsAsString%></p>
              <!-- end: tags as string -->

              <!-- start: publish date -->
              <p><%=_cogCmsNewsItem.PublishedDate%></p>
              <!-- end: publish date -->

              <!-- start: image -->
              <picture>
                <source srcset="<%=_cogCmsNewsItem.Image%>?width=1140" media="(min-width: 1200px)" width="1140">
                <source srcset="<%=_cogCmsNewsItem.Image%>?width=936" media="(min-width: 992px)" width="936">
                <source srcset="<%=_cogCmsNewsItem.Image%>?width=696" media="(min-width: 768px)" width="696">
                <img src="<%=_cogCmsNewsItem.Image%>?width=540" alt="<%=_cogCmsNewsItem.Title%>" />
              </picture>
              <!-- end: image -->

              <!-- start: grid -->
              <% 
              If Not String.IsNullOrEmpty(_cogCmsNewsItem.Grid) Then
                Response.Write(_cogCmsNewsItem.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
              End If
              %>
              <!-- end: grid -->

              <!-- start: cta -->
              <a class="btn btn-primary" href="/contact-us/?Enquiry_Type=General%20Enquiry&amp;Interest=<%=_cogCmsNewsItem.Title%>">Enquire</a>
              <!-- end: cta -->
              
            </div>
          </div>
        </div>
      </section>
      <!-- end: page content -->

    </main>
          
    <!--#include file="/inc/components/footer.aspx" -->

	</form>
	<!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>

