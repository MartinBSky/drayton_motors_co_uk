<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsserviceBookingBelowForm As CogCmsPanelItem = CmsPanelService.GetPanel("serviceBookingBelowForm")
  ReadOnly _cogCmsserviceBookingStep2 As CogCmsPanelItem = CmsPanelService.GetPanel("serviceBookingStep2")
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Service Booking - Step 2")
</script>
<!DOCTYPE html>
<!--[if lt IE 7]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive" />
    <meta name="robots"
        content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
      window.dataLayer.push({
        pageType: "Service Booking - Step 2",
      });

      window.bsk = {pageType: 'Service Booking - Step 2'}
    </script>
    <!-- Flatpickr -->
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <bsk-page-hero-img title="<%=_cogCmsPageFolder.Title %>"
                img-src="<%=_cogCmsPageFolder.Image %>">
            </bsk-page-hero-img>
            <section class="py-5 py-xl-7">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-sm-8 col-md-7">
                            <% modifyAndRenderGrid(_cogCmsserviceBookingStep2.Grid) %>
                            <!--#include file="/inc/forms/service-booking-2.aspx" -->
                        </div>
                        <div class="col-12 col-sm-4 col-md-5 mb-4">
                            <fieldset id="service-booking-form-2"
                                class="service-booking">
                                <div class="widget">
                                    <h3>Price match promise</h3>
                                </div>
                                <div class="widget">
                                    <h3>Can't be bothered with forms?</h3>
                                    <p class="tel">
                                        Ask questions & book over the phone<br /><i class="far fa-phone"></i>
                                        <strong>
                                            <COG:COGDealerRepeater_V1 ID="DealerServiceTel"
                                                runat="server"
                                                Template="/COGTemplates/Dealer/DealerTelephone.ascx"
                                                LoadOnPostBack="True" />
                                        </strong>
                                    </p>
                                </div>
                            </fieldset>
                        </div>
                    </div>
                    <% modifyAndRenderGrid(_cogCmsserviceBookingBelowForm.Grid) %>
                </div>
            </section>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>