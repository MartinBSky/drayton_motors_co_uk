<%@ Page Language="vb" AutoEventWireup="false" CodeFile="default.aspx.vb" Inherits="_default" %>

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
      'pageType': 'Multi-step Valuation - Step 1'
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
            <div class="progress-wrap step1">
              <p>You are 3 steps away from your valuation</p>
              <div class="valuation-progress progress">
                <div class="valuation-progress__bar progress-bar" role="progressbar" style="width: 25%;" aria-valuenow="25" aria-valuemin="0" aria-valuemax="100"></div>
              </div>
            </div>


            <form class="multi-step-valuation-form multi-step-valuation-form--step-1">
              <fieldset class="valuation step1">
                <div class="row">
                  <div class="col-12">
                    <p class="multi-step-valuation-form__instructions">
                      <asp:Literal ID="Start" runat="server" Text="Welcome to the #sitename# car valuation service. It's a simple 3-step process that will allow us to value your car. Please type the vehicle&rsquo;s registration number into the box below and then click continue." Visible="true" />
                      <asp:Literal ID="FoundCar" runat="server" Text="Your car details are below, if they are correct then click continue." Visible="false" />
                      <asp:Literal ID="NotFoundCar" runat="server" Text="Sorry, we couldn't find your car. Please fill in the form below to continue." Visible="false" />
                    </p>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field multi-step-valuation-form__field--registration form__field">
                      <label for="Regno" class="multi-step-valuation-form__label form__label">Registration<span class="required">*</span></label>
                      <asp:TextBox ID="Regno" runat="server" CssClass="reg-plate reg-plate--transparent"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Regno" ID="RequiredFieldValidator1" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter your vehicle's registration number
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12 col-lg-4">
                    <div class="multi-step-valuation-form__field form__field" id="tr1" runat="server">
                      <label for="Make" class="multi-step-valuation-form__label form__label">Make <span class="required">*</span></label>
                      <asp:TextBox ID="Make" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Make" ID="RequiredFieldValidator2" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter the make of your vehicle
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12 col-lg-4">
                    <div class="multi-step-valuation-form__field form__field" id="tr2" runat="server">
                      <label for="Model" class="multi-step-valuation-form__label form__label">Model <span class="required">*</span></label>
                      <asp:TextBox ID="Model" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Model" ID="RequiredFieldValidator3" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter the model of your vehicle
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12 col-lg-4">
                    <div class="multi-step-valuation-form__field form__field" id="tr3" runat="server">
                      <label for="Version" class="multi-step-valuation-form__label form__label">Version <span class="required">*</span></label>
                      <asp:TextBox ID="Version" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Version" ID="RequiredFieldValidator4" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter the version of your vehicle
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field" id="tr4" runat="server">
                      <label for="FuelField" class="multi-step-valuation-form__label form__label">Fuel Type <span class="required">*</span></label>
                      <asp:TextBox ID="FuelField" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="FuelField" ID="RequiredFieldValidator5" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter the fuel type of your vehicle
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field" id="tr5" runat="server">
                      <label for="ManYear" class="multi-step-valuation-form__label form__label">Year of manufacture <span class="required">*</span></label>
                      <asp:TextBox ID="ManYear" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="ManYear" ID="RequiredFieldValidator6" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter the year of your vehicle
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field" id="tr6" runat="server">
                      <label for="Engine" class="multi-step-valuation-form__label form__label">Engine Size <span class="required">*</span></label>
                      <asp:TextBox ID="Engine" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Engine" ID="RequiredFieldValidator7" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter your vehicle's engine size
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field" id="tr7" runat="server">
                      <label for="Doors" class="multi-step-valuation-form__label form__label">Number of doors <span class="required">*</span></label>
                      <asp:TextBox ID="Doors" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Doors" ID="RequiredFieldValidator8" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter the amount of doors your vehicle has
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field" id="tr8" runat="server">
                      <label for="Colour" class="multi-step-valuation-form__label form__label">Colour <span class="required">*</span></label>
                      <asp:TextBox ID="Colour" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Colour" ID="RequiredFieldValidator9" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter your vehicle's colour
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field" id="tr9" runat="server">
                      <label for="Transmission" class="multi-step-valuation-form__label form__label">Transmission <span class="required">*</span></label>
                      <asp:TextBox ID="Transmission" runat="server" CssClass="input input--full-width form__input multi-step-valuation-form__input"></asp:TextBox>
                      <asp:RequiredFieldValidator ControlToValidate="Transmission" ID="RequiredFieldValidator10" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                        <div class="alert alert-danger" role="alert">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="sr-only">Error:</span>
                          Please enter your vehicle's transmission
                        </div>
                      </asp:RequiredFieldValidator>
                    </div>
                  </div>

                  <div class="col-12">
                    <div class="multi-step-valuation-form__field form__field">
                      <asp:LinkButton ID="DaPrev" runat="server" Text="&laquo; Go Back" Style="display: none;" />
                      <asp:Button ID="DaNext" runat="server" Text="Continue" class="btn btn--primary" ValidationGroup="a" />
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