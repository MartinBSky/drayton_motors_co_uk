<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation2.aspx.vb" Inherits="valuation2" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>#pagetitle#</title>
  <meta name="description" content="#pagedescription#">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Multi-step Valuation - Step 2'
    });
  </script>
</head>
<body class="page page_step-valuation">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <main class="main page__main" id="main">

      <div class="container">
        <div class="row">
          <div class="col-12">

            <div class="progress-wrap step2">
              <p>You are 2 steps away from your valuation</p>
              <div class="progress">
                <div class="progress-bar" role="progressbar" style="width: 50%;" aria-valuenow="50" aria-valuemin="0" aria-valuemax="100"></div>
              </div>
            </div>

            <h1>Value My Car</h1>
            <p>Below you will see the details of the car that matches your number plate. Please confirm that these details are correct and answer the remaining questions. When you've completed this, please click the continue button.</p>

            <div class="booking-summary">
              <h4><strong>Your Car:</strong> <asp:Literal ID="CarDetails" runat="server" /></h4>
            </div>

            <form class="form-horizontal">
              <fieldset class="valuation step2">

                <div class="form-group clearfix">
                  <label for="Mileage" class="col-sm-2 control-label">What is the current mileage? <span class="required">*</span></label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="Mileage" runat="server" required="true" CssClass="form-control" />
                    <asp:RequiredFieldValidator ControlToValidate="Mileage" ID="RequiredFieldValidator2" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                      <div class="alert alert-danger" role="alert">
                        <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                        <span class="sr-only">Error:</span>
                        Please enter your vehicle's mileage
                      </div>
                    </asp:RequiredFieldValidator>
                  </div>
                </div>

                <div class="form-group clearfix">
                  <div class="col-sm-offset-2 col-sm-10">
                    <asp:LinkButton ID="DaPrev" runat="server" Text="&laquo; Go Back" cssClass="btn btn-default" />
                    <asp:Button ID="DaNext" runat="server" Text="Continue" class="btn btn--primary" ValidationGroup="a" />
                  </div>
                </div>

              </fieldset>
            </form>
          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>