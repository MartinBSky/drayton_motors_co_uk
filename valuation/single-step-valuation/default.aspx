<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Valuation.aspx.vb" Inherits="ServiceBooking" %>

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
      'pageType': 'Single Step Valuation' 
    });
  </script>
</head>
<body class="page page_valuation">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->
    <main class="main page__main" id="main">  
      <div class="container"> 
        <div class="row">

          <h1 class="col-12">Value My Vehicle</h1>

          <div class="col-12 col-md-7">
            <form class="form single-step-valuation-form">
              <asp:Panel id="pnlStep1" runat="server">
                <fieldset class="single-step-valuation-form__fieldset form__fieldset">
                  <div class="row">
                    <legend class="col-12">
                      <h2>
                        Tell Us About Your Car
                      </h2>
                    </legend>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtRegNo" class="single-step-valuation-form__label form__label">Registration <span class="required">*</span></label>
                        <div class="single-step-valuation-form__reg-lookup">
                          <asp:TextBox ID="txtRegNo" runat="server" CssClass="input reg-plate reg-plate--inline reg-plate--transparent"></asp:TextBox>
                          <asp:Button ID="btnRegNoLookup" runat="server" Text="Look Up Reg" CausesValidation="true" ValidationGroup="vgRegNoLookup" CssClass="btn btn--primary"/>
                        </div>

                        <asp:RequiredFieldValidator ID="rfvRegNo" runat="server" ErrorMessage="*Please enter your vehicle's registration number" ControlToValidate="txtRegNo" ValidationGroup="vgRegNoLookup" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="sr-only">Error:</span>
                            Please enter your vehicle's registration number
                          </div>
                        </asp:RequiredFieldValidator>

                        <asp:RequiredFieldValidator ID="rfvRegNo2" runat="server" ErrorMessage="*Please enter your vehicle's registration number" ControlToValidate="txtRegNo" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="sr-only">Error:</span>
                            Please enter your vehicle's registration number
                          </div>
                        </asp:RequiredFieldValidator>

                        <asp:Label ID="lblRegNotFound" runat="server" Visible="false" Text="*Unfortunately we couldn't find your vehicle in our system. Please complete your vehicle's details below" ForeColor="Red" Display="Dynamic" >
                          <div class="alert alert-danger" role="alert">
                            <span class="sr-only">Error:</span>
                            Unfortunately we couldn't find your vehicle in our system. Please complete your vehicle's details below
                          </div>
                        </asp:Label>
                      </div>
                    </div>

                    <div class="col-12 col-md-4">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtMake" class="single-step-valuation-form__label form__label">Make <span class="required">*</span></label>
                        <asp:TextBox ID="txtMake" runat="server" CssClass="input input--full-width"></asp:TextBox>						
                        <asp:RequiredFieldValidator ID="rfvMake" runat="server" ErrorMessage="*Please enter the make of your vehicle" ControlToValidate="txtMake" Display="Dynamic" >
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter the make of your vehicle
                          </div>
                        </asp:RequiredFieldValidator>
                      </div>
                    </div>

                    <div class="col-12 col-md-4">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtModel" class="single-step-valuation-form__label form__label">Model <span class="required">*</span></label>
                        <asp:TextBox ID="txtModel" runat="server" CssClass="input input--full-width"></asp:TextBox>						
                        <asp:RequiredFieldValidator ID="rfvModel" runat="server" ErrorMessage="*Please enter the model of your vehicle" ControlToValidate="txtModel" Display="Dynamic" >
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter the model of your vehicle
                          </div>
                        </asp:RequiredFieldValidator>					
                      </div>
                    </div>

                    <div class="col-12 col-md-4">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtYear" class="single-step-valuation-form__label form__label">Year <span class="required">*</span></label>
                        <asp:TextBox ID="txtYear" runat="server" CssClass="input input--full-width"></asp:TextBox>						
                        <asp:RequiredFieldValidator ID="rfvYear" runat="server" ErrorMessage="*Please enter the year of your vehicle" ControlToValidate="txtYear" Display="Dynamic" >
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter the year of your vehicle
                          </div>
                        </asp:RequiredFieldValidator>					
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtFuel" class="single-step-valuation-form__label form__label">Fuel type <span class="required">*</span></label>
                          <asp:TextBox ID="txtFuel" runat="server" CssClass="input input--full-width"></asp:TextBox>						
                          <asp:RequiredFieldValidator ID="rfvFuel" runat="server" ErrorMessage="*Please enter the fuel type of your vehicle" ControlToValidate="txtFuel" Display="Dynamic" >
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter the fuel type of your vehicle
                            </div>
                          </asp:RequiredFieldValidator>					
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtMileage" class="single-step-valuation-form__label form__label">Mileage <span class="required">*</span></label>
                          <asp:TextBox ID="txtMileage" runat="server" CssClass="input input--full-width"></asp:TextBox>						
                          <asp:RequiredFieldValidator ID="rfvMileage" runat="server" ErrorMessage="*Please enter your vehicle's mileage" ControlToValidate="txtMileage" Display="Dynamic">
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter your vehicle's mileage
                            </div>
                          </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revMileage" runat="server" ControlToValidate="txtMileage" ErrorMessage="*Please enter only numbers for mileage" ValidationExpression="^\d+$" Display="Dynamic" >
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter only numbers for mileage
                          </div>
                        </asp:RegularExpressionValidator>				
                      </div>
                    </div>
                  </div>
                </fieldset>


                <fieldset class="single-step-valuation-form__fieldset form__fieldset">
                  <legend>
                    <h2>
                      Vehicle you are interested in
                    </h2>
                  </legend>
                  
                  <div class="single-step-valuation-form__field form__field">
                    <label for="txtInterested" class="single-step-valuation-form__label form__label">Vehicle information</label>
                      <asp:TextBox ID="txtInterested" runat="server" CssClass="input input--full-width"></asp:TextBox>										
                  </div> 

                </fieldset>

                <fieldset class="single-step-valuation-form__fieldset form__fieldset">  

                  <div class="row">
                    <legend class="col-12">
                      <h2>
                        Tell Us About You
                      </h2>
                    </legend>
                    
                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="ddlTitle" class="single-step-valuation-form__label form__label">Your title</label>
                          <asp:DropDownList ID="ddlTitle" runat="server" CssClass="input input--full-width">
                            <asp:ListItem Value="">Please select</asp:ListItem>
                            <asp:ListItem>Mr</asp:ListItem>
                            <asp:ListItem>Mrs</asp:ListItem>
                            <asp:ListItem>Miss</asp:ListItem>
                            <asp:ListItem>Dr</asp:ListItem>
                          </asp:DropDownList>										
                      </div> 

                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtForename" class="single-step-valuation-form__label form__label">Your forename</label>
                          <asp:TextBox ID="txtForename" runat="server" CssClass="input input--full-width"></asp:TextBox>								
                      </div> 

                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtForename" class="single-step-valuation-form__label form__label">Your surname <span class="required">*</span></label>
                          <asp:TextBox ID="txtSurname" runat="server" CssClass="input input--full-width"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="rfvSurname" runat="server" ErrorMessage="*Please enter your surname" ControlToValidate="txtSurname" Display="Dynamic" >
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter your surname
                            </div>
                          </asp:RequiredFieldValidator>							
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtPostCode" class="single-step-valuation-form__label form__label">Your postcode <span class="required">*</span></label>
                          <asp:TextBox ID="txtPostCode" runat="server" CssClass="input input--full-width"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="rfvPostCode" runat="server" ErrorMessage="*Please enter your post code" ControlToValidate="txtPostCode" ValidationGroup="vgPostCodeLookup" Display="Dynamic">
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter your post code
                            </div>
                          </asp:RequiredFieldValidator>	
                          <asp:RequiredFieldValidator ID="rfvPostCode2" runat="server" ErrorMessage="*Please enter your post code" ControlToValidate="txtPostCode" Display="Dynamic">
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter your post code
                            </div>
                          </asp:RequiredFieldValidator>						
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                          <asp:Button ID="btnPostCodeLookup" runat="server" Text="Find Address" CausesValidation="true" ValidationGroup="vgPostCodeLookup" CssClass="btn btn--primary"/>
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="lbAddresses" class="single-step-valuation-form__label form__label">Your address</label>
                          <asp:ListBox ID="lbAddresses" runat="server" Height="100px" CssClass="input input--full-width"></asp:ListBox>							
                      </div> 
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtAddress1" class="single-step-valuation-form__label form__label">Address line 1 <span class="required">*</span></label>
                          <asp:TextBox ID="txtAddress1" runat="server" CssClass="input input--full-width"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="rfvAddress1" runat="server" ErrorMessage="*Please enter the first line of your address" ControlToValidate="txtAddress1" Display="Dynamic" >
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter the first line of your address
                            </div>
                          </asp:RequiredFieldValidator>					
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtAddress2" class="single-step-valuation-form__label form__label">Address line 2</label>
                          <asp:TextBox ID="txtAddress2" runat="server" CssClass="input input--full-width"></asp:TextBox>				
                      </div>
                    </div>

                    <div class="col-12 col-md-6">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtTown" class="single-step-valuation-form__label form__label">Town</label>
                          <asp:TextBox ID="txtTown" runat="server" CssClass="input input--full-width"></asp:TextBox>				
                      </div>
                    </div>

                    <div class="col-12 col-md-6">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtCounty" class="single-step-valuation-form__label form__label">County</label>
                          <asp:TextBox ID="txtCounty" runat="server" CssClass="input input--full-width"></asp:TextBox>				
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtTelephone" class="single-step-valuation-form__label form__label">Telephone <span class="required">*</span></label>
                          <asp:TextBox ID="txtTelephone" runat="server" CssClass="input input--full-width"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="rfvTelephone" runat="server" ErrorMessage="*Please enter your telephone number" ControlToValidate="txtTelephone" Display="Dynamic">
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please enter your telephone number
                            </div>
                          </asp:RequiredFieldValidator>					
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="txtEmail" class="single-step-valuation-form__label form__label">Email address <span class="required">*</span></label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="input input--full-width"></asp:TextBox>
                        <asp:RequiredFieldValidator id="rfvEmail" runat="server" ErrorMessage="*Please enter your email address" ControlToValidate="txtEmail" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter your email address
                          </div>
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ErrorMessage="*Please enter a valid email address" ControlToValidate="txtEmail" ValidationExpression="^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter a valid email address
                          </div>
                        </asp:RegularExpressionValidator>					
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                        <label for="ddlDealers" class="single-step-valuation-form__label form__label">Your preferred branch <span class="required">*</span></label>
                          <asp:DropDownList ID="ddlDealers" runat="server" CssClass="input input--full-width"></asp:DropDownList>
                          <asp:RequiredFieldValidator id="rfvDealers" runat="server" ErrorMessage="*Please choose your preferred branch" InitialValue="0" ControlToValidate="ddlDealers" Display="Dynamic">
                            <div class="alert alert-danger" role="alert">
                              <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                              <span class="sr-only">Error:</span>
                              Please choose your preferred branch
                            </div>
                          </asp:RequiredFieldValidator>					
                      </div>
                    </div>

                    <div class="col-12">
                      <div class="single-step-valuation-form__check-list">
                        <div class="single-step-valuation-form__check">
                          <asp:CheckBox ID="chkPost" runat="server" Text="Letter" TextAlign="Left"></asp:CheckBox>
                        </div>
                        <div class="single-step-valuation-form__check">
                          <asp:CheckBox ID="chkText" runat="server" Text="SMS" TextAlign="Left"></asp:CheckBox>
                        </div>
                        <div class="single-step-valuation-form__check">
                          <asp:CheckBox ID="chkPhone" runat="server" Text="Phone" TextAlign="Left"></asp:CheckBox>
                        </div>
                        <div class="single-step-valuation-form__check">
                          <asp:CheckBox ID="chkEmail" runat="server" Text="Email" TextAlign="Left"></asp:CheckBox>
                        </div>
                      </div>
                    </div>
                    
                    <div class="col-12">
                      <div class="single-step-valuation-form__field form__field">
                          <asp:Button ID="btnSubmit" runat="server" Text="Send" CSSClass="btn btn--primary"/>
                      </div>
                    </div>
                  </div>
                </fieldset>
              </asp:Panel>
            </form>
          </div>

          <div class="col-12 col-md-5">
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