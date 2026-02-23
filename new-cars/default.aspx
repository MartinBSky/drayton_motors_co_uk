<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsNewCarsSection As CogCmsNewCarsSection = CmsNewCarService.GetNewCarsSection()
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsNewCarsSection.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsNewCarsSection.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 

    <% If String.IsNullOrEmpty(_cogCmsNewCarsSection.SeoInformation.CanonicalLink) Then %>
      <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewCarsSection.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>

    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageTitle': 'New Car Landing' 
    });
  </script>
</head>
<body class="page page_new-car-results">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main" id="main">

      <!-- start: page content -->
      <section class="section">
        <div class="container">

          <div class="row">
            <div class="col-12">

              <!-- start: new car section title -->
              <h1><%=_cogCmsNewCarsSection.Title %></h1>
              <!-- end: new car section title -->

              <!-- start: new car section body -->
              <%=_cogCmsNewCarsSection.Body %>
              <!-- end: new car section body -->

            </div>
          </div>

          <% If _cogCmsNewCarsSection.Manufacturers.Any() Then %>
          <!-- start: new car franchise -->
          <div class="row">

            <% For Each manufacturer In _cogCmsNewCarsSection.Manufacturers %>
              <!--#include file="/COGTemplates/COGCMS/NewCarFranchise.aspx" -->
            <% Next %>

          </div>
          <!-- end: new car franchise -->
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
