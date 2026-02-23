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
          <div class="col-12">

            <h1>Value My Vehicle</h1>
    
              <form class="form-horizontal">
                <asp:Panel id="pnlStep1" runat="server">                
            
                  <fieldset>
                    <legend>Tell Us About Your Car</legend>

                    <div class="form-group clearfix">
                      <label for="txtRegNo" class="col-sm-2 control-label">Registration <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <asp:TextBox ID="txtRegNo" runat="server" CssClass="input input--full-width regplate-bg"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRegNo" runat="server" ErrorMessage="*Please enter your vehicle's registration number" ControlToValidate="txtRegNo" ValidationGroup="vgRegNoLookup" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter your vehicle's registration number
                          </div>
                        </asp:RequiredFieldValidator>
                     
                        <asp:RequiredFieldValidator ID="rfvRegNo2" runat="server" ErrorMessage="*Please enter your vehicle's registration number" ControlToValidate="txtRegNo" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Please enter your vehicle's registration number
                          </div>
                        </asp:RequiredFieldValidator>				
                        <asp:Label ID="lblRegNotFound" runat="server" Visible="false" Text="*Unfortunately we couldn't find your vehicle in our system. Please complete your vehicle's details below" ForeColor="Red" Display="Dynamic" >
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="sr-only">Error:</span>
                            Unfortunately we couldn't find your vehicle in our system. Please complete your vehicle's details below
                          </div>
                        </asp:Label>
                      </div>
                    </div>

                    <div class="form-group clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <asp:Button ID="btnRegNoLookup" runat="server" Text="Look Up Reg" CausesValidation="true" ValidationGroup="vgRegNoLookup" CssClass="btn btn--primary"/>  
                      </div>
                    </div>
                              
                    <div class="form-group clearfix">
                      <label for="txtMake" class="col-sm-2 control-label">Make <span class="required">*</span></label>
                      <div class="col-sm-10">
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
                                
                    <div class="form-group clearfix">
                      <label for="txtModel" class="col-sm-2 control-label">Model <span class="required">*</span></label>
                      <div class="col-sm-10">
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
                                
                  <div class="form-group clearfix">
                    <label for="txtYear" class="col-sm-2 control-label">Year <span class="required">*</span></label>
                    <div class="col-sm-10">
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
                               
                <div class="form-group clearfix">
                  <label for="txtFuel" class="col-sm-2 control-label">Fuel type <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                               
                <div class="form-group clearfix">
                  <label for="txtMileage" class="col-sm-2 control-label">Mileage <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                           
              </fieldset>
                            
                            
              <fieldset>
                <legend>Vehicle you are interested in</legend>
                
                <div class="form-group clearfix">
                  <label for="txtInterested" class="col-sm-2 control-label">Vehicle information</label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtInterested" runat="server" CssClass="input input--full-width"></asp:TextBox>										
                  </div>
                </div> 
                               
              </fieldset>
                            
              <fieldset>  
                <legend>Tell Us About You</legend>
                  
                <div class="form-group clearfix">
                  <label for="ddlTitle" class="col-sm-2 control-label">Your title</label>
                  <div class="col-sm-10">
                    <asp:DropDownList ID="ddlTitle" runat="server" CssClass="input input--full-width">
                      <asp:ListItem Value="">Please select</asp:ListItem>
                      <asp:ListItem>Mr</asp:ListItem>
                      <asp:ListItem>Mrs</asp:ListItem>
                      <asp:ListItem>Miss</asp:ListItem>
                      <asp:ListItem>Dr</asp:ListItem>
                    </asp:DropDownList>										
                  </div>
                </div> 
                              
                <div class="form-group clearfix">
                  <label for="txtForename" class="col-sm-2 control-label">Your forename</label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtForename" runat="server" CssClass="input input--full-width"></asp:TextBox>								
                  </div>
                </div> 
                                       
                <div class="form-group clearfix">
                  <label for="txtForename" class="col-sm-2 control-label">Your surname <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                                
                <div class="form-group clearfix">
                  <label for="txtPostCode" class="col-sm-2 control-label">Your postcode <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                                
                <div class="form-group clearfix">
                  <div class="col-sm-offset-2 col-sm-10">
                    <asp:Button ID="btnPostCodeLookup" runat="server" Text="Find Address" CausesValidation="true" ValidationGroup="vgPostCodeLookup" CssClass="btn btn--primary"/>
                  </div>
                </div>
                               
                <div class="form-group clearfix">
                  <label for="lbAddresses" class="col-sm-2 control-label">Your address</label>
                  <div class="col-sm-10">
                    <asp:ListBox ID="lbAddresses" runat="server" Height="100px" CssClass="input input--full-width"></asp:ListBox>							
                  </div>
                </div> 
                               
                <div class="form-group clearfix">
                  <label for="txtAddress1" class="col-sm-2 control-label">Address line 1 <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                                
                <div class="form-group clearfix">
                  <label for="txtAddress2" class="col-sm-2 control-label">Address line 2</label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtAddress2" runat="server" CssClass="input input--full-width"></asp:TextBox>				
                  </div>
                </div>
                                
                <div class="form-group clearfix">
                  <label for="txtTown" class="col-sm-2 control-label">Town</label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtTown" runat="server" CssClass="input input--full-width"></asp:TextBox>				
                  </div>
                </div>
                               
                <div class="form-group clearfix">
                  <label for="txtCounty" class="col-sm-2 control-label">County</label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtCounty" runat="server" CssClass="input input--full-width"></asp:TextBox>				
                  </div>
                </div>
                                
                <div class="form-group clearfix">
                  <label for="txtTelephone" class="col-sm-2 control-label">Telephone <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                               
                <div class="form-group clearfix">
                  <label for="txtEmail" class="col-sm-2 control-label">Email address <span class="required">*</span></label>
                  <div class="col-sm-10">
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
                               
                <div class="form-group clearfix">
                  <label for="ddlDealers" class="col-sm-2 control-label">Your preferred branch <span class="required">*</span></label>
                  <div class="col-sm-10">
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

                <asp:CheckBox ID="chkPost" runat="server" Text="Letter" TextAlign="Left"></asp:CheckBox>
                <asp:CheckBox ID="chkText" runat="server" Text="SMS" TextAlign="Left"></asp:CheckBox>
                <asp:CheckBox ID="chkPhone" runat="server" Text="Phone" TextAlign="Left"></asp:CheckBox>
                <asp:CheckBox ID="chkEmail" runat="server" Text="Email" TextAlign="Left"></asp:CheckBox>
                               
                <div class="form-group clearfix">
                  <div class="col-sm-offset-2 col-sm-10">
                    <asp:Button ID="btnSubmit" runat="server" Text="Send" CSSClass="btn btn--primary"/>
                  </div>
                </div>
                                
              </fieldset>
                        
              </asp:Panel>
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