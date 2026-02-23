<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsTestimonials As CogCmsTestimonialsSection = CmsTestimonialService.GetTestimonialsSection(
    CogCmsTestimonialOrderBy.DateOldestFirst)
</script>
<!DOCTYPE html>
<!--[if lt IE 7]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title>#pagetitle#</title>
    <meta name="description"
        content="#pagedescription#" />
    <meta name="author"
        content="Bluesky Interactive" />
    <meta name="robots"
        content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
    <asp:PlaceHolder runat="server">
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      pageType: "Reviews",
    });

    window.bsk = {
      pageType: 'Reviews'
    }
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <!--#include file="/inc/modules/template-logic/not-null-or-empty-checker.aspx" -->
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">Reviews Components</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements reviews component variations. See <a href="/examples/page-templates/reviews">page templates</a> for examples in use.</p>
                </div>
            </div>
        </section>
        <main class="main"
            id="main">
            <div class="container-fluid">
                <!-- Page Hero BG Image Default : START -->
                <div class="container-xxl">
                    <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Reviews Default</h3>
                </div>
                <!--#include file="./default/reviews-list.aspx" -->
                <!-- Page Hero BG Image Default : START -->
                <div class="container-xxl">
                    <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Reviews With Cognition Data Source</h3>
                </div>
                <!--#include file="./cognition/reviews-list.aspx" -->
                <!-- Page Hero BG Image Default : START -->
                <div class="container-xxl">
                    <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Reviews Bordered</h3>
                </div>
                <!--#include file="./bordered/reviews-list.aspx" -->
                <!-- Page Hero BG Image Default : START -->
                <div class="container-xxl">
                    <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Reviews Bordered Focused Top</h3>
                </div>
                <!--#include file="./bordered-focused-top/reviews-list.aspx" -->
            </div>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>