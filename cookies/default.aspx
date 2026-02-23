<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Cookie Notice")
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>#pagetitle#</title>
  <meta name="description" content="#pagedescription#">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Cookies' 
    });

    window.bsk = {pageType: 'Cookies'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main mb-5" id="main">
      <section class="container">
        <h1><%= _cogCmsPageFolder.Title %></h1>
      </section>

      <section class="container">
        <% 
        If Not String.IsNullOrEmpty(_cogCmsPageFolder.Grid) Then
          Response.Write(_cogCmsPageFolder.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
        End If
        %>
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
                  <input class="form-check-input" id="non-essential-cookies-inline" type="checkbox" <% If NonEssentialCookies.Active Then %>checked <% End If %>/>
                  <label class="form-check-label" for="non-essential-cookies-inline">Enable non-essential cookies</label>
                </div>
              <% End If %>
            </div>
          </div>
        </div>
      </div>
      <% End If %>

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

</body>
</html>
