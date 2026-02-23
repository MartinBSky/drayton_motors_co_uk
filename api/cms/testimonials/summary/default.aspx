<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsTestimonialsSection As CogCmsTestimonialsSection = CmsTestimonialService.GetTestimonialsSection()
  </script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <title>Testimonials Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <script bsk-data-response="details"
        type="application/json">
        {
            "title": <%= safeJSON( _cogCmsTestimonialsSection.Title) %>,
            "body": <%= safeJSON( prepareGrid( _cogCmsTestimonialsSection.Body ) ) %>,
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsTestimonialsSection.SeoInformation.CanonicalLink) %>,
                "metaDescription": <%= safeJSON( _cogCmsTestimonialsSection.SeoInformation.MetaDescription) %>,
                "metaTitle": <%= safeJSON( _cogCmsTestimonialsSection.SeoInformation.MetaTitle) %>
            },
            "testimonials": [
                <% For Each testimonial As CogCmsTestimonial In _cogCmsTestimonialsSection.Testimonials %>
                {
                    "body": <%= safeJSON( prepareGrid( testimonial.Body ) ) %>,
                    "date": <%= safeJSON( testimonial.Date) %>,
                    "image": <%= safeJSON( testimonial.Image) %>,
                    "location": <%= safeJSON( testimonial.Location) %>,
                    "rating": <%= safeJSON( testimonial.Rating) %>,
                    "sourceName": <%= safeJSON( testimonial.SourceName) %>,
                    "tagsAsString": <%= safeJSON( testimonial.TagsAsString) %>
                }<% If Not testimonial.Equals(_cogCmsTestimonialsSection.Testimonials.Last) Then %>,<% End If %>
                <% Next %>
            ]
        }
     </script>
</form>

</html>