<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Find Us")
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
			'pageType': 'Find Us' 
		});
	</script>
</head>
<body class="page page__find-us find-us" id="find-us">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->
    
    <div class="container">
      <h1><%=_cogCmsPageFolder.Title %></h1>
      <%=_cogCmsPageFolder.Grid %>

      <aside class="find-us__search find-us-search">
        <div class="find-us-search__field find-us-search__field--quick">
          <label for="quick-search">Quick search</label>
          <input type="text" name="quick-search" id="find-us-search__quick-search-input" placeholder="Type to search" class="input">
        </div>
        <div class="find-us-search__field find-us-search__field--postcode">
          <label for="postcode">Postcode</label>
          <div class="text-submit"> 
            <input type="text" name="postcode" class="text-submit__input" id="find-us-search__postcode-input" placeholder="Postcode">
            <button class="btn btn--primary text-submit__button" id="find-us-search__postcode-submit">
              <i class="icon icon-search2"></i>
            </button>
          </div>
        </div>
        <div class="find-us-search__field find-us-search__field--location">
          <label for="current-location">Use Current Location</label>
          <button class="btn btn--primary" id="find-us-search__current-location">Location Search</button>
        </div>
      </aside>
    </div>

    <div class="container">
      <main class="main page__main" id="main">
        <COG:COGDealerRepeater_V2
          ID="FindUsRepeater"
          runat="server"
          Template="/COGTemplates/Dealer/FindUsRepeater.ascx"
        />
      </main>
    </div>

      <!--#include file="/inc/components/footer.aspx" -->
  </form>

  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
