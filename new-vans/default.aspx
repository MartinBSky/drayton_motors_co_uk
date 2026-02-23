<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsNewVansSection As CogCmsNewVansSection = CmsNewVanService.GetNewVansSection()
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsNewVansSection.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsNewVansSection.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 

    <% If String.IsNullOrEmpty(_cogCmsNewVansSection.SeoInformation.CanonicalLink) Then %>
      <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewVansSection.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>

    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageTitle': 'New Van Landing' 
    });
  </script>
</head>
<body class="page page_new-van-results">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main" id="main">

      <!-- start: page content -->
      <section class="section">
        <div class="container">

          <div class="row">
            <div class="col-12">

              <!-- start: new vans section title -->
              <h1><%=_cogCmsNewVansSection.Title %></h1>
              <!-- end: new vans section title -->

              <!-- start: new vans section body -->
              <%=_cogCmsNewVansSection.Body %>
              <!-- end: new vans section body -->

            </div>
          </div>

          <% If _cogCmsNewVansSection.Manufacturers.Any() Then %>
          <!-- start: new vans franchise -->
          <div class="row">

            <% For Each manufacturer In _cogCmsNewVansSection.Manufacturers %>
              <!--#include file="/COGTemplates/COGCMS/NewVanFranchise.aspx" -->
            <% Next %>

          </div>
          <!-- end: new vans franchise -->
          <% End If %>

        </div>
      </section>
      <!-- end: page content -->
      
    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

</body>
</html>
