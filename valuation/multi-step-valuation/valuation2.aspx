<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation2.aspx.vb" Inherits="valuation2" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation")
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive" />
  <meta name="robots" content="index,follow,noodp,noydir" />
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
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <COG:ParasolPage ID="ParasolPage" runat="server" DynamicLoad="True" PageType="Custom"  />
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

    <main class="main" id="main">

      <bsk-progress-bar max-step="4" step="2"></bsk-progress-bar>

      <bsk-form-layout>

        <div slot="heading">
          <h1><%= _cogCmsPageFolder.Title %></h1>   
        </div>

        <div slot="form">

          <div class="booking-summary d-none">
            <h4><strong>Your Car:</strong> <asp:Literal ID="CarDetails" runat="server" /></h4>
          </div>

          <form class="multi-step-valuation-form multi-step-valuation-form--step-2">
            <fieldset class="valuation">

              <h2>Tell us your current mileage</h2>

              <div class="multi-step-valuation-mb-3 mb-3">
                <label for="Mileage" class="multi-step-valuation-form-label form-label">Current mileage <span class="required">*</span></label>
                  <asp:TextBox ID="Mileage" runat="server" required="true" CssClass="form-control" placeholder="Enter your current mileage"/>
                  <asp:RequiredFieldValidator ControlToValidate="Mileage" ID="RequiredFieldValidator2" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a" >
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please enter your vehicle's mileage
                    </div>
                  </asp:RequiredFieldValidator>
              </div>

              <div class="d-flex justify-content-between mt-4 gap-3">
                <asp:LinkButton
                  ID="DaPrev"
                  class="btn"
                  runat="server"
                >
                <i class="fa-light fa-arrow-left-long-to-line"></i> Back
                </asp:LinkButton>
                <asp:Button
                  ID="DaNext"
                  runat="server"
                  Text="Continue"
                  class="btn btn-primary"
                  ValidationGroup="a"
                />
              </div>


            </fieldset>
          </form>
        </div>

      </bsk-form-layout>

      <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/foot/foot.aspx" -->
</body>
</html>