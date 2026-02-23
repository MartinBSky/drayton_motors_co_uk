<%@ Page Language="VB" AutoEventWireup="false" CodeFile="CAPValuation.aspx.vb" Inherits="CAPValuation" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="act" %>

<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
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
      'pageType': 'CAP Valuation - Form' 
    });

    window.bsk = {pageType: 'CAP Valuation - Form'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    
    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">    
        
      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
      <ContentTemplate>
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
            <div class="col">
              <p>Have you considered part exchanging your current vehicle to help you get that new model you've had your eye on? Part ex-ing is a popular solution for helping to bring those costs down, and ensuring you get the new car you really need. At <a href="/"><%=Website_Name.Text%></a>, we're proud to offer not only a comprehensive range of new and <a href="/advanced-search">used </a> cars at brilliant prices, but a comprehensive solution for trading in your old vehicle and helping you budget for the best as well.</p> 
              <h2>Part Exchanging Your Car with <%=Website_Name.Text%></h2>
              <p>Through our easy to use <a href="/valuation/">car valuation</a> system, we make finding out what your vehicle is worth quick and easy. Of course, our expert team are experienced in finding the best deals and solutions for a truly expansive array of circumstances; so no matter your current car or the needs for your next one, we can help! To begin, simply fill in your registration number on the plate below, and fill out the rest of the form! If you'd like to know more, simply give your nearest dealer a call today!</p>
            </div><!-- Col End -->
          </div><!-- Row End -->
        </div><!-- Container End -->
            
        <div class="container"> 
          <div class="row">
            <form class="form-horizontal">
              <div id="Step1" runat="server">                        
                <div class="col">

                  <p>If you're planning to part-exchange your current car, fill in this form to find out how much you can expect to receive against the price of a new vehicle.</p>

                  <fieldset>
                    <legend>Step One Your Vehicle</legend>
                    <div class="mb-3 clearfix">
                      <label for="txtReg" class="col-sm-2 control-label">Enter Your Registration <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <asp:TextBox ID="txtReg" runat="server" CssClass="form-control"></asp:TextBox>						
                        <asp:RequiredFieldValidator ID="rfvReg" runat="server" ControlToValidate="txtReg" ForeColor="Red" Text="Enter Your Registration" Display="Dynamic" CssClass="error">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please enter Your Registration
                          </div>
                        </asp:RequiredFieldValidator>
                        <asp:Label ID="lblRegNotFound" runat="server" Visible="false" CssClass="alert alert-danger" style="display:block;">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Registration not found
                        </asp:Label>
                      </div>
                    </div>
                  
                    <div class="mb-3 clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Find My Vehicle Click']);">
                          <asp:Button id="btnCarWebLookup" runat="server" Text="Find My Vehicle" CssClass="btn btn-primary" />
                        </span>
                      </div>
                    </div>              
                  
                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                      <ProgressTemplate><img src="/assets/img/valuation/loading.gif" class="img-responsive center-block" /></ProgressTemplate>
                    </asp:UpdateProgress>
                  
                    <div class="powered"><img src="/assets/img/valuation/cap.png"  alt="Cap Logo" class="img-responsive center-block"></div>
                  </fieldset>
                  
                </div><!-- Col End -->
              </div><!-- Step 1 End -->


              <div id="Step2" runat="server" visible="false">
                <div class="col">        

                  <fieldset>
                    <legend>Step Two Your Details</legend>
                    
                    <div class="mb-3 clearfix">
                      <div class="col-md-4">
                        <div class="cap-image"><asp:Image ID="imgCAPImage" runat="server" CssClass="img-responsive center-block" /></div>
                      </div>
                      <div class="col-md-8">
                        <h4><asp:Label ID="lblVehicle" runat="server" ></asp:Label></h4>
                        <p><asp:LinkButton ID="btnWrongVehicle" runat="server" CausesValidation="false" CssClass="btn btn-primary">Is this the wrong vehicle?</asp:LinkButton></p>
                        <label for="txtMileage">Mileage <span class="required">*</span></label>
                        <asp:TextBox id="txtMileage" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMileage" runat="server" ControlToValidate="txtMileage" ForeColor="Red" Text="Enter your vehicles current mileage" Display="Dynamic" CssClass="valuation-error">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please enter your vehicles current mileage
                          </div>
                        </asp:RequiredFieldValidator>
                        <act:FilteredTextBoxExtender ID="txtMileage_FilteredTextBoxExtender" runat="server" Enabled="True" TargetControlID="txtMileage" ValidChars="0123456789"></act:FilteredTextBoxExtender>
                      </div>
                    </div>
                  </fieldset>

                  <fieldset>
                    <legend>Your Details</legend>
                    
                    <div class="mb-3 clearfix">
                      <label for="ddlTitle" class="col-sm-2 control-label">Title</label>
                      <div class="col-sm-10">
                        <asp:DropDownList ID="ddlTitle" runat="server" CssClass="form-control">
                          <asp:ListItem>Please select...</asp:ListItem>
                          <asp:ListItem>Mr</asp:ListItem>
                          <asp:ListItem>Mrs</asp:ListItem>
                          <asp:ListItem>Miss</asp:ListItem>
                        </asp:DropDownList>					
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <label for="txtFirstName" class="col-sm-2 control-label">First Name <span class="required">*</span></label>
                      <div class="col-sm-10">	
                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>					
                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ForeColor="Red" Text="Enter your first name" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please enter your first name
                          </div>
                        </asp:RequiredFieldValidator>
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <label for="txtLastName" class="col-sm-2 control-label">Last Name <span class="required">*</span></label>
                      <div class="col-sm-10">	
                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>					
                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" ForeColor="Red" Text="Enter your last name" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please enter your last name
                          </div>
                        </asp:RequiredFieldValidator>
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <label for="txtTelephone" class="col-sm-2 control-label">Telephone <span class="required">*</span></label>
                      <div class="col-sm-10">	
                        <asp:TextBox ID="txtTelephone" runat="server" CssClass="form-control"></asp:TextBox>					
                        <asp:RequiredFieldValidator ID="rfvTelephone" runat="server" ControlToValidate="txtTelephone" ForeColor="Red" Text="Enter your telephone number" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please enter your telephone number
                          </div>
                        </asp:RequiredFieldValidator>
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <label for="txtEmail" class="col-sm-2 control-label">Email <span class="required">*</span></label>
                      <div class="col-sm-10">	
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>					
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ForeColor="Red" Text="Enter your email" Display="Dynamic">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please enter your email
                          </div>
                        </asp:RequiredFieldValidator>
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <label for="ddlDealership" class="col-sm-2 control-label">Nearest Branch <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <asp:DropDownList ID="ddlDealership" runat="server" CssClass="form-control"></asp:DropDownList>					
                        <asp:CompareValidator ID="cvDealership" runat="server" ControlToValidate="ddlDealership" Operator="NotEqual" ValueToCompare="0" ForeColor="Red" Text="Select your nearest branch" Display="Dynamic" CssClass="error">
                          <div class="alert alert-danger" role="alert">
                            <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                            <span class="visually-hidden">Error:</span>
                            Please select your nearest branch
                          </div>
                        </asp:CompareValidator>
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <p>We may use your details to provide you with information by post, telephone, fax, email, SMS or WAP technology about our products and services or to obtain your opinions through market research. If you do not wish to be contacted in the future, please tick the following boxes:</p>
                        <div class="checkbox">
                          <label><asp:CheckBox ID="chkOptOutPhone" runat="server" /> Phone</label>
                        </div>
                        <div class="checkbox">
                          <label><asp:CheckBox ID="chkOptOutEmail" runat="server" /> Email</label>
                        </div>
                        <div class="checkbox">
                          <label><asp:CheckBox ID="chkOptOutPost" runat="server" /> Post</label>
                        </div>
                      </div>
                    </div>
                    
                    <div class="mb-3 clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <p onClick="_gaq.push(['_trackEvent', 'Valuation', 'Get My Valuation Click']);">
                        <asp:Button id="btnCAPValuation" runat="server" Text="Get My Valuation" CssClass="btn btn-primary" />
                        </p>
                        <asp:Label ID="lblValuationError" runat="server" Text="Unfortunately we cannot provide an instant valuation for your vehicle at this time" Visible="false" ForeColor="Red" CssClass="alert alert-danger" style="display:block;">
                          <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                          <span class="visually-hidden">Error:</span>
                          Unfortunately we cannot provide an instant valuation for your vehicle at this time
                        </asp:Label>
                      </div>
                    </div>
                    
                    <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                      <ProgressTemplate><img src="/assets/img/valuation/loading.gif" class="img-responsive center-block" /></ProgressTemplate>
                    </asp:UpdateProgress>
                    
                    <div class="powered"><img src="/assets/img/valuation/cap.png" alt="Cap Logo" class="img-responsive center-block" /></div>
                  </fieldset>
                </div><!-- Col End -->
              </div><!-- Step 2 End -->
            </form> 
          </div><!-- Row End -->
        </div><!-- Container End -->
                
      </ContentTemplate>
      </asp:UpdatePanel>
            
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
