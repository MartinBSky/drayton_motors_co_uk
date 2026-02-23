<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsserviceBookingBelowForm As CogCmsPanelItem = CmsPanelService.GetPanel("serviceBookingBelowForm")
  ReadOnly _cogCmsserviceBookingStep2 As CogCmsPanelItem = CmsPanelService.GetPanel("serviceBookingStep2")
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Service Booking")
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
        pageType: "Service Booking - Step 2",
      });

      window.bsk = {pageType: 'Service Booking - Step 2'}
    </script>
  </head>
  <body class="page">
    <form id="form1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

      <!--#include file="/inc/components/header.aspx" -->

      <main class="main mb-5" id="main">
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
                    <li class="breadcrumb-item active" aria-current="page"><%= _cogCmsPageFolder.Title %></li>
                  </ol>
                </nav>
              </div>
            </div>
          </div>
        </div>

        <div class="container">
          <div class="row">
            <div class="col-12 col-sm-8 col-md-7">
              <% 
              If Not String.IsNullOrEmpty(_cogCmsserviceBookingStep2.Grid) Then
                Response.Write(_cogCmsserviceBookingStep2.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
              End If
              %>
              <!--#include file="/inc/forms/service-booking-2.aspx" -->
            </div>
            <div class="col-12 col-sm-4 col-md-5 mb-4">
              <fieldset id="service-booking-form-2" class="service-booking">
                <div class="widget">
                  <h3>Price match promise</h3>
                </div>
                <div class="widget">
                  <h3>Can't be bothered with forms?</h3>
                  <p class="tel">
                    Ask questions & book over the phone<br /><i
                      class="far fa-phone"
                    ></i>
                    <strong
                      ><COG:COGDealerRepeater_V1
                        ID="DealerServiceTel"
                        runat="server"
                        Template="/COGTemplates/DealerTelephone.ascx"
                        LoadOnPostBack="True"
                    /></strong>
                  </p>
                  <div class="break"></div>
                  <p class="live-chat">
                    Easy instant online chat with one of our advisors<br /><i
                      class="far fa-comment"
                    ></i>
                    <strong>Live Chat</strong>
                  </p>
                </div>
              </fieldset>
            </div>
          </div>
          <% 
          If Not String.IsNullOrEmpty(_cogCmsserviceBookingBelowForm.Grid) Then
            Response.Write(_cogCmsserviceBookingBelowForm.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
          End If
          %>
        </div>
      </main>

      <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/js/js-foot.aspx" -->
  </body>
</html>
