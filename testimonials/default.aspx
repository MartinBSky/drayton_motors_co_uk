<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsTestimonials As CogCmsTestimonialsSection = CmsTestimonialService.GetTestimonialsSection(CogCmsTestimonialOrderBy.DateOldestFirst)
</script>

<!DOCTYPE html>
<!--[if lt IE 7]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
  <head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>#pagetitle#</title>
    <meta name="description" content="#pagedescription#" />
    <meta name="author" content="Bluesky Interactive" />
    <meta name="robots" content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
    <asp:PlaceHolder runat="server">
      <COG:SEOCanonical runat="server" />
      <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>

    <script>
      window.dataLayer.push({
        pageType: "Testimonials",
      });

      window.bsk = {pageType: 'Testimonials'}
    </script>
  </head>
  <body class="page">
    <form id="form1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
      <!--#include file="/inc/components/header.aspx" -->
      <main class="main mb-5" id="main">
        <div class="container">
          <h1>Testimonials</h1>
          <% If _cogCmsTestimonials.Testimonials.Any() Then %>
          <div class="testimonial-listing">
            <div class="row">

              <% For each testimonial In _cogCmsTestimonials.Testimonials %>
                <div class="col-12">
                  <!--#include file="/COGTemplates/COGCMS/Testimonials.aspx" -->
                </div>
              <% Next %>
            
            </div>
          </div>
          <% End If %>
        </div>
      </main>
      <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/js/js-foot.aspx" -->
  </body>
</html>
