<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
	ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Thank You")
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
	<meta http-equiv="X-UA-Compatible" content="IE=edge" />
	<title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
	<%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
	<meta name="author" content="Bluesky Interactive" />
	<meta name="robots" content="index,follow,noodp,noydir" />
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
      'pageType': 'Thank You' 
    });

    window.bsk = {pageType: 'Thank You'}
  </script>
</head>
<body v-cloak class="page thankyou">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/tracking/datalayer/datalayer-thankyou.aspx" -->
    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main" id="main">        
        
      <div class="container thankyou-content"> 
          <div class="text-center">
            <h1 class="mb-4"><%=_cogCmsPageFolder.Title %></h1>
            <p class="mb-4">One of our team will be in touch soon in response to your enquiry.</p>
            <a href="/" class="btn btn-primary">Return to homepage</a>
          </div>
      </div>
<!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
      <!--#include file="/inc/modules/spotlights/site.aspx" -->
        
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
