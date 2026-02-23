<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsCareersItem As CogCmsCareersItem = CmsCareersService.GetCareersItem()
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
    <title><%=_cogCmsCareersItem.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsCareersItem.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsCareersItem.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsCareersItem.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!-- Open Graph meta tags -->
        <meta property="og:site_name"
            content="<%=Website_Name.Text%>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <meta property="og:title"
            content="<%=_cogCmsCareersItem.Title%>" />
        <meta property="og:description"
            content="<%=_cogCmsCareersItem.Synopsis%>" />
        <% If String.IsNullOrEmpty(_cogCmsCareersItem.SeoInformation.CanonicalLink) Then %>
        <% Response.Write("<meta property=""og:url"" content=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + Server.HtmlEncode(Request.RawUrl.ToString()) + """ />") %>
        <% Else %>
        <% Response.Write("<meta property=""og:url"" content=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsCareersItem.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <meta property="og:image"
            content="<%=_cogCmsCareersItem.ListImage %>" />
        <!-- /Open Graph meta tags -->
        <script>
            window.dataLayer = window.dataLayer || [];
            window.dataLayer.push({
                'pageType': 'Careers details page - <%=_cogCmsCareersItem.Title%>'
            });
            window.bsk = {
                pageType: 'Careers Details'
            }
        </script>
        <!--#include file="/inc/head/head.aspx" -->
        <COG:CssBundle Files="/css/pages/careers/style.css"
            runat="server" />
    </asp:PlaceHolder>
</head>

<body v-cloak
    class="page careers-details">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main id="main"
            class="section-mb-3">
            <section class="container-xxl">
                <!-- css grid layout to manage RWD content positioning across x and y axis -->
                <div class="career-grid">
                    <article class="career-back back-button section-py-1">
                        <a class="btn btn-light btn-sm "
                            href="/careers/">
                            <i class="fa-solid fa-angle-left"></i>
                            All Vacancies
                        </a>
                    </article>
                    <article class="career-summary">
                        <h1 class="_vm_page-title"><%=_cogCmsCareersItem.Title%></h1>
                        <div class="row">
                            <p class="col-auto">
                                <span>
                                    <i class="text-secondary fa-regular fa-map-pin"></i>
                                </span>
                                <span>Location: <%=_cogCmsCareersItem.Location %></span>
                            </p>
                            <p class="col-auto">
                                <span>
                                    <i class="text-secondary fa-solid fa-circle-sterling"></i>
                                </span>
                                <span>Salary: £<%=_cogCmsCareersItem.Salary %></span>
                            </p>
                            <p class="col-auto">
                                <span>
                                    <i class="text-secondary fa-regular fa-sitemap"></i>
                                </span>
                                <span>Department: <%=_cogCmsCareersItem.Department %></span>
                            </p>
                            <p class="col-auto">
                                <span>
                                    <i class="fa-solid fa-car text-secondary"></i>
                                </span>
                                <span>Driver Licence Required: <%=_cogCmsCareersItem.DrivingLicenseRequired %></span>
                            </p>
                        </div>
                        <p class="career-benefits"><span class="fw-semi">Benefits:</span>
                            <%=_cogCmsCareersItem.Benefits %>
                        </p>
                        <p class="career-hours"><span class="fw-semi">Working Hours:</span>
                            <%=_cogCmsCareersItem.WorkingHours %>
                        </p>
                        <p class="career-reference-number"><span class="fw-semi">Reference Number:</span>
                            <%=_cogCmsCareersItem.ReferenceNumber %>
                        </p>
                        <p class="career-spec d-flex align-items-center gap-2">
                            <span class="fw-semi">
                                Full Job Specification:
                            </span>
                            <a href="<%=_cogCmsCareersItem.Pdf %>"
                                target="_blank">
                                <span>
                                    <i class="fa-regular fa-file-pdf text-danger fs-4"></i>
                                </span>
                            </a>
                        </p>
                    </article>
                    <section class="career-cms-grid">
                        <%=_cogCmsCareersItem.Grid %>
                    </section>
                    <article class="career-apply text-center mt-3 bg-light p-7">
                        <h4>Interested in this job?</h4>
                        <p>Join our lovely team. Apply today.</p>
                        <a class="btn btn-primary"
                            href="/careers/application/?Enquiry_Type=Business%20hire%20enquiry&Job_Reference=<%=_cogCmsCareersItem.Title%> <%=_cogCmsCareersItem.ReferenceNumber %>">Apply Now</a>
                    </article>
                    <!--#include file="/careers/other-vacancies-aside.aspx" -->
                </div>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>