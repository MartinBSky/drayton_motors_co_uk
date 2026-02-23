<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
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
    <title>Bluesky Pages</title>
    <meta name="description"
        content="#pagedescription#">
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
      'pageTitle': 'CMS Pages'
    });
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <!-- start: page content -->
            <section class="section">
                <div class="container">
                    <div class="row">
                        <div class="col-12">
                            <h1>COG CMS Pages Landing Page (Hardcoded)</h1>
                            <p>Overview page of <strong>COG CMS Pages</strong>. Hardcoded link through to Pages (folders).</p>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-12 col-md-6 col-lg-4">
                            <article class="card">
                                <div class="card-body">
                                    <h2 class="card-title">Website UI</h2>
                                    <p class="card-body">Help the website build its visual identity and feel with the UI kit.</p>
                                    <a href="/pages/website-ui/"
                                        class="btn btn-primary">View Website UI</a>
                                </div>
                            </article>
                        </div>
                    </div>
                </div>
            </section>
            <!-- end: page content -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>