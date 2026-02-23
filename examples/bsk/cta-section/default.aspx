<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
  ReadOnly _cogCmsInlineOffers As List(Of CogCmsOfferInline) = CmsOffersService.GetInlineOffersByTag("")
  ReadOnly _cogCmsOffers As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsOffersSection.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsOffersSection.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsOffersSection.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': '<%=_cogCmsOffersSection.Title%>'
    });
    window.bsk = {
      pageType: '<%=_cogCmsOffersSection.Title%>'
    }
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">CTA Section Components</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements demo page cta and cta full width components.</p>
                </div>
            </div>
        </section>
        <main class="main"
            id="main">
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">default</h3>
            </div>
            <bsk-cta-section title="Default CTA"
                body-text="Lorem ipsum dolor sit amet consectetur adipisicing elit. Sint nobis tempora itaque ipsam eius expedita optio totam, praesentium aut."
                btn-text="Click me"
                aspectRatio="16/9"
                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/blclfs3z/leanna-2-best.jpg">
            </bsk-cta-section>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">part exchange</h3>
            </div>
            <bsk-cta-section is="part-exchange"
                title="Part exchange your vehicle"
                body-text="Enter your registration number and mileage to get a free valuation today."
                btn-text="Get a Free Valuation"
                single="false"
                aspectRatio="16/9"
                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/blclfs3z/leanna-2-best.jpg">
            </bsk-cta-section>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">service booking</h3>
            </div>
            <bsk-cta-section is="service-booking"
                title="Servicing at Boilerplate"
                body-text="At boilerplate we know your car better than anyone, that’s why our highly-trained technicians are always on hand to help keep your car on the road. Book your car in for a service today using the form below."
                btn-text="Book a service"
                single="false"
                aspectRatio="16/9"
                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/blclfs3z/leanna-2-best.jpg">
            </bsk-cta-section>
            <hr>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">full width default</h3>
            </div>
            <bsk-cta-section-full-width title="Standard Full Width CTA Section"
                body-text="Demo of the Standard Full Width CTA Section."
                btn-text="Get a Free Valuation"
                single="false"
                aspectRatio="16/9"
                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/blclfs3z/leanna-2-best.jpg">
            </bsk-cta-section-full-width>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">full width part exchage</h3>
            </div>
            <bsk-cta-section-full-width is="part-exchange"
                title="Part exchange your vehicle"
                body-text="Enter your registration number and mileage to get a free valuation today."
                btn-text="Get a Free Valuation"
                single="false"
                aspectRatio="16/9"
                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/blclfs3z/leanna-2-best.jpg">
            </bsk-cta-section-full-width>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">full width service booking</h3>
            </div>
            <section>
                <bsk-cta-section-full-width is="service-booking"
                    title="Servicing at Boilerplate"
                    body-text="At boilerplate we know your car better than anyone, that’s why our highly-trained technicians are always on hand to help keep your car on the road. Book your car in for a service today using the form below."
                    btn-text="Book a service"
                    single="false"
                    aspectRatio="16/9"
                    img-src="https://bluesky-cogcms.cdn.imgeng.in/media/blclfs3z/leanna-2-best.jpg">
                </bsk-cta-section-full-width>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>