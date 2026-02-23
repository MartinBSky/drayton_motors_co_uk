<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation2.aspx.vb" Inherits="valuation2" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation")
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
      'pageType': 'Multi-step Valuation - Step 2'
    });

    window.bsk = {pageType: 'Multi-step Valuation - Step 2'}
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:ParasolPage ID="ParasolPage"
            runat="server"
            DynamicLoad="True"
            PageType="Custom" />
        <%
      Dim pageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType

      If String.IsNullOrWhiteSpace(pageType) Then
          ParasolPage.CustomPageType = "CMS Page"
      Else
          If pageType.ToLower() = "custom" Then
              ParasolPage.CustomPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgeCustomPageType
          Else
              ParasolPage.DynamicPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType
          End If
      End if

      ParasolPage.TrackEvent()
    %>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <div class="py-5 bg-light mb-2">
                <div class="container">
                    <div class="row row align-items-sm-center">
                        <div class="col-12 col-md-6">
                            <h1 class="h4 mb-0 text-capitalize"><%= _cogCmsPageFolder.Title %></h1>
                        </div>
                        <div class="col-12 col-md-6">
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb breadcrumb-no-gutter justify-content-md-end mb-0">
                                    <li class="breadcrumb-item"><a href="/">Home</a></li>
                                    <li class="breadcrumb-item active"
                                        aria-current="page"><%= _cogCmsPageFolder.Title %></li>
                                </ol>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container">
                <div class="row">
                    <div class="col-12 col-lg-7">
                        <div class="progress-wrap step2">
                            <p>You are 2 steps away from your valuation</p>
                            <div class="valuation-progress progress">
                                <div class="valuation-progress__bar progress-bar"
                                    role="progressbar"
                                    style="width: 50%;"
                                    aria-valuenow="50"
                                    aria-valuemin="0"
                                    aria-valuemax="100"></div>
                            </div>
                        </div>
                        <div class="booking-summary">
                            <h4><strong>Your Car:</strong>
                                <asp:Literal ID="CarDetails"
                                    runat="server" />
                            </h4>
                        </div>
                        <form class="multi-step-valuation-form multi-step-valuation-form--step-2">
                            <fieldset class="valuation step2">
                                <div class="multi-step-valuation-mb-3 mb-3">
                                    <label for="Mileage"
                                        class="multi-step-valuation-form-label form-label">What is the current mileage? <span class="required">*</span></label>
                                    <asp:TextBox ID="Mileage"
                                        runat="server"
                                        required="true"
                                        CssClass="form-control " />
                                    <asp:RequiredFieldValidator ControlToValidate="Mileage"
                                        ID="RequiredFieldValidator2"
                                        runat="server"
                                        ErrorMessage="Required"
                                        Display="Dynamic"
                                        ValidationGroup="a">
                                        <div class="alert alert-danger"
                                            role="alert">
                                            <span class="glyphicon glyphicon-exclamation-sign"
                                                aria-hidden="true"></span>
                                            <span class="visually-hidden">Error:</span>
                                            Please enter your vehicle's mileage
                                        </div>
                                    </asp:RequiredFieldValidator>
                                </div>
                                <div class="multi-step-valuation-mb-3 mb-3">
                                    <asp:LinkButton ID="DaPrev"
                                        runat="server"
                                        Text="&laquo; Go Back"
                                        class="btn" />
                                    <asp:Button ID="DaNext"
                                        runat="server"
                                        Text="Continue"
                                        class="btn btn-primary"
                                        ValidationGroup="a" />
                                </div>
                            </fieldset>
                        </form>
                    </div>
                    <div class="col-12 col-lg-5">
                        <section class="section contact-us__dealers">
                            <COG:COGDealerRepeater_V2 ID="DealerLocation"
                                runat="server"
                                Template="/COGTemplates/Dealer/DealerLocationRepeater.ascx"
                                LoadOnPostBack="True"
                                DealersToInclude="8630" />
                        </section>
                    </div>
                </div>
            </div>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>