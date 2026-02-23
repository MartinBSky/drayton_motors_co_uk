<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation3.aspx.vb" Inherits="valuation3" %>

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
      'pageType': 'Multi-step Valuation - Step 3'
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

          <h1 class="col-12">Value My Car</h1>

          <div class="col-12 col-lg-7">

            <div class="progress-wrap step3">
              <p>You are 2 steps away from your valuation</p>
              <div class="valuation-progress progress">
                <div class="valuation-progress__bar progress-bar" role="progressbar" style="width: 75%;" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100"></div>
              </div>
            </div>

            <div class="booking-summary">
              <h2><strong>Your Car:</strong> <asp:Literal ID="CarDetails" runat="server" /></h2>
            </div>

            <p>You're nearly finished. All we need now is a few more details including your contact information, which we will use to let you know our valuation of your car. When you have filled out the form, please click the get valuation button and we'll contact you within 24 hours (one working day).</p>

            <form class="form-horizontal">
              <fieldset class="valuation step4">
                <div class="row">
                  <legend class="col-12">
                    <h2>
                      Your contact details
                    </h2>
                  </legend>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="Dealership" class="multi-step-valuation-form__label form__label">Your preferred dealership <span class="required">*</span></label>
                      <asp:DropDownList ID="Dealership" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:DropDownList>
                      <asp:RequiredFieldValidator ControlToValidate="Dealership" ID="RequiredFieldValidator0" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please choose an option for the above
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12 col-md-4">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="Title" class="multi-step-valuation-form__label form__label">Title <span class="required">*</span></label>
                      <asp:DropDownList ID="Title" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input">
                        <asp:ListItem Value="">Please select</asp:ListItem>
                        <asp:ListItem>Mr</asp:ListItem>
                        <asp:ListItem>Mrs</asp:ListItem>
                        <asp:ListItem>Miss</asp:ListItem>
                        <asp:ListItem>Dr</asp:ListItem>
                      </asp:DropDownList>
                      <asp:RequiredFieldValidator ControlToValidate="Title" ID="RequiredFieldValidator1" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please choose an option for the above
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12 col-md-4">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="FirstName" class="multi-step-valuation-form__label form__label">Your first name <span class="required">*</span></label>
                      <asp:TextBox ID="FirstName" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input" />
                      <asp:RequiredFieldValidator ControlToValidate="FirstName" ID="RequiredFieldValidator2" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please choose an option for the above
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12 col-md-4">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="LastName" class="multi-step-valuation-form__label form__label">Your last name <span class="required">*</span></label>
                      <asp:TextBox ID="LastName" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input" />
                      <asp:RequiredFieldValidator ControlToValidate="LastName" ID="RequiredFieldValidator5" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please choose an option for the above
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="EmailAddress" class="multi-step-valuation-form__label form__label">Your email address <span class="required">*</span></label>
                      <asp:TextBox ID="EmailAddress" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input" />
                      <asp:RequiredFieldValidator ControlToValidate="EmailAddress" ID="RequiredFieldValidator3" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter a valid email address
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="Daytime" class="multi-step-valuation-form__label form__label">Your telephone number <span class="required">*</span></label>
                      <asp:TextBox ID="Daytime" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input" />
                      <asp:RequiredFieldValidator ControlToValidate="Daytime" ID="RequiredFieldValidator4" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter a daytime telephone number
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="Evening" class="multi-step-valuation-form__label form__label">Your mobile number</label>
                      <asp:TextBox ID="Evening" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input" />
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <label for="Postcode" class="multi-step-valuation-form__label form__label">Your postcode <span class="required">*</span></label>
                      <asp:TextBox ID="Postcode" runat="server" required="true" CssClass="input input--full-width form__input multi-step-valuation-form__input" />
                      <asp:RequiredFieldValidator ControlToValidate="Postcode" ID="RequiredFieldValidator6" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter your postcode
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <div class="checkbox">

                      </div>
                      <div class="form__field contact-us-form__field">
                        <div class="form-check form-check-inline">
                          <asp:CheckBox ID="chkPost" runat="server" CssClass="form-check-input"></asp:CheckBox>
                          <label class="form-check-label" for="chkPost">Letter</label>
                        </div>
                        <div class="form-check form-check-inline">
                          <asp:CheckBox ID="chkText" runat="server" CssClass="form-check-input"></asp:CheckBox>
                          <label class="form-check-label" for="chkText">SMS</label>
                        </div>
                        <div class="form-check form-check-inline">
                          <asp:CheckBox ID="chkPhone" runat="server" CssClass="form-check-input"></asp:CheckBox>
                          <label class="form-check-label" for="chkPhone">Phone</label>
                        </div>
                        <div class="form-check form-check-inline">
                          <asp:CheckBox ID="chkEmail" runat="server" CssClass="form-check-input"></asp:CheckBox>
                          <label class="form-check-label" for="chkEmail">Email</label>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <asp:LinkButton ID="DaPrev" runat="server" Text="&laquo; Go Back" cssClass="btn btn-default" />
                      <asp:Button ID="DaNext" runat="server" Text="Get Valuation" class="btn btn--primary" ValidationGroup="a" />
                    </div>
                  </div>
                </div>
              </fieldset>
            </form>
          </div>
          
          <div class="col-12 col-lg-5">
            <section class="section contact-us__dealers">
              <COG:COGDealerRepeater_V2 ID="DealerLocation" runat="server" Template="/COGTemplates/Dealer/DealerLocationRepeater.ascx" LoadOnPostBack="True" DealersToInclude="710710" />
						</section>
          </div>

        </div>
      </div>

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>

