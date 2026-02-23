<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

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
      'pageType': 'CAP Commercial Valuation - Form' 
    });
  </script>
</head>
<body class="page page_cap-valuation">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    
    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main page__main" id="main">  
        
      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
      <ContentTemplate>
        
        <div class="container"> 
          <div class="row">
            <div class="col">

              <h1>Van Valuation</h1>
              <p>Have you considered part exchanging your current vehicle to help you get that new model you’ve had your eye on? Part ex-ing is a popular solution for helping to bring those costs down, and ensuring you get the new van you really need. At <a href="/">#sitename#</a>, we’re proud to offer not only a comprehensive range of new and <a href="/advanced-search">used </a> vans at brilliant prices, but a comprehensive solution for trading in your old vehicle and helping you budget for the best as well.</p> 
              <h2>Part Exchanging Your Van with #sitename#</h2>
              <p>Through our easy to use <a href="/valuation/">van valuation</a> system, we make finding out what your vehicle is worth quick and easy. Of course, our expert team are experienced in finding the best deals and solutions for a truly expansive array of circumstances; so no matter your current car or the needs for your next one, we can help! To begin, simply fill in your registration number on the plate below, and fill out the rest of the form! If you’d like to know more, simply give your nearest dealer a call today!</p>
                
            </div><!-- Col End -->
          </div><!-- Row End -->
        </div><!-- Container End -->
            
        <div class="container"> 
          <div class="row">
        
            <form class="form-horizontal">                   
              <div class="col">

                <p>If you're planning to part-exchange your current van, fill in this form to find out how much you can expect to receive against the price of a new vehicle.</p>

                <asp:Panel ID="lookup" runat="server">
                  <fieldset>
                    <legend>Your Vehicle</legend>
                    <div class="form-group clearfix">
                      <label for="regNumber" class="col-sm-2 control-label">Registration <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <COG:CarWebTextBox ID="regNumber" runat="server" DataField="VehicleRegNumber" Required="true" CssClass="form-control" />
                      </div>
                    </div>
                  
                    <div class="form-group clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Find My Vehicle Click']);">
                          <COG:CarWebRegLookup ID="regLookup" runat="server" SuccessPanel="success" FailurePanel="failure" NoValuationPanel="noValuation" TimeoutPanel="timeout" Timeout="1500" Text="Find My Vehicle" Mode="ForValuation" OnClientClick="return isFormValid();" CssClass="btn btn--primary" />
                        </span>
                      </div>
                    </div>
                  </fieldset>
                </asp:Panel>
              
                <asp:Panel ID="success" runat="server">
                  <fieldset>
                    <legend>Your Vehicle</legend>
                    <div class="form-group clearfix">
                      <div class="col-md-4">
                        <div class="cap-image"><COG:CarWebImage ID="cwi1" runat="server" CssClass="img-responsive center-block" IsCommercial="true"/></div>
                      </div>
                      <div class="col-md-8">
                        <h4>
                        <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMake"></COG:CarWebDataFieldLiteral>
                        <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleModel"></COG:CarWebDataFieldLiteral>
                        <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleVersion"></COG:CarWebDataFieldLiteral>
                        <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleBodyType"></COG:CarWebDataFieldLiteral>
                        <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleFuelType"></COG:CarWebDataFieldLiteral>
                        </h4>
                        <p><a class="btn btn--primary" href="">Is this the wrong vehicle?</a></p>
                        <label for="mileage">Mileage <span class="required">*</span></label>
                        <COG:ValuationTextBox ID="mileage" runat="server" DataField="VehicleMileage" Placeholder="Mileage" Required="true" MinValue="1" CssClass="form-control" />
                      </div>
                    </div>
                  </fieldset>

                  <fieldset>
                    <legend>Your Details</legend>
                  
                    <div class="form-group clearfix">
                      <label for="title" class="col-sm-2 control-label">Title</label>
                      <div class="col-sm-10">
                        <COG:CustomerContactDropDown ID="title" runat="server" DataField="ContactTitle" DefaultOptionText="Please select..." DropDownValues="Mr,Mrs,Miss" Required="true" CssClass="form-control" />				
                      </div>
                    </div>
                  
                    <div class="form-group clearfix">
                      <label for="firstname" class="col-sm-2 control-label">First Name <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <COG:CustomerContactTextBox ID="firstname" runat="server" DataField="ContactFirstName" Placeholder="First name" Required="true" CssClass="form-control" />
                      </div>
                    </div>
                  
                    <div class="form-group clearfix">
                      <label for="lastname" class="col-sm-2 control-label">Last Name <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <COG:CustomerContactTextBox ID="lastname" runat="server" DataField="ContactLastName" Placeholder="Last name" Required="true" CssClass="form-control" />
                      </div>
                    </div>
                  
                    <div class="form-group clearfix">
                      <label for="tel" class="col-sm-2 control-label">Phone <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <COG:CustomerContactTextBox ID="tel" runat="server" DataField="ContactTelNumber" Placeholder="In case we have any questions" Required="true" CssClass="form-control" />
                      </div>
                    </div>
                  
                    <div class="form-group clearfix">
                      <label for="email" class="col-sm-2 control-label">Email <span class="required">*</span></label>
                      <div class="col-sm-10">	
                        <COG:CustomerContactTextBox ID="email" runat="server" DataField="ContactEmailAddress" Placeholder="We'll send your valuation direct to your inbox" ValidatorType="email" Required="true" CssClass="form-control" />
                      </div>
                    </div>
                  
                    <div class="form-group clearfix">
                      <label for="dealerid" class="col-sm-2 control-label">Nearest Branch <span class="required">*</span></label>
                      <div class="col-sm-10">
                        <COG:DealerSelect ID="dealerid" runat="server" CssClass="form-control" SortBy="NameAsc" DefaultOptionText="Which dealership would you like to talk to?" Required="true"></COG:DealerSelect>
                      </div>
                    </div>

                    <div class="whole">
                      <COG:ServerSideValidationErrorsList ID="errors2" runat="server"></COG:ServerSideValidationErrorsList>
                    </div>

                    <div class="form-group clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <p>Please select all the methods by which you are happy to be contacted in future:</p>
                        <div class="checkbox">
                          <label><COG:CustomerContactOptIn ID="opt_in_post" runat="server" Type="Post" CssClass="chkbox"></COG:CustomerContactOptIn> Post</label>
                        </div>
                        <div class="checkbox">
                          <label><COG:CustomerContactOptIn ID="opt_in_email" runat="server" Type="Email" CssClass="chkbox"></COG:CustomerContactOptIn> Email</label>
                        </div>
                        <div class="checkbox">
                          <label><COG:CustomerContactOptIn ID="opt_in_text" runat="server" Type="SMS" CssClass="chkbox"></COG:CustomerContactOptIn> Text</label>
                        </div>
                        <div class="checkbox">
                          <label><COG:CustomerContactOptIn ID="opt_in_phone" runat="server" Type="Phone" CssClass="chkbox"></COG:CustomerContactOptIn> Phone</label>
                        </div>
                      </div>
                    </div>

                    <div class="form-group clearfix">
                      <div class="col-sm-offset-2 col-sm-10">
                        <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Get My Valuation Click']);">
                          <COG:ValuationGetValuation runat="server" SendFailedPageUrl="/valuation/cap-valuation-commercial/error/default.aspx" ThankYouPageUrl="/valuation/cap-valuation-commercial/thankyou/default.aspx" Text="Get My Valuation" OnClientClick="return isFormValid();" CssClass="btn btn--primary" SendToBlueskyLMS="true" IsCommercial="true" >
                            <COG:DealerToCustomerEmailParams ID="cep3" runat="server" EmailSubject="Your Car Valuation" EmailTemplate="/valuation/cap-valuation-commercial/ToCustomer.htm" />
                            <COG:CustomerToDealerEmailParams ID="dep3" runat="server" EmailSubject="New Valuation Request" EmailTemplate="/valuation/cap-valuation-commercial/ToDealer.htm" EnquiryType="Valuation Request" EnquiryTarget="Dealer" />
                          </COG:ValuationGetValuation>
                        </span>
                      </div>
                    </div>
                  </fieldset>	
                </asp:Panel>
              
                <asp:Panel ID="failure" runat="server">
                  <p><strong>Sorry, we couldn't find your vehicle's details.</strong></p>
                </asp:Panel>

                <asp:Panel ID="timeout" runat="server">
                  <p><strong>Sorry, we can't check your vehicle's details at this time.</strong></p>
                </asp:Panel>

                <asp:Panel ID="noValuation" runat="server">
                  <p><span class="alert alert-danger">Unfortunately we cannot provide an instant valuation for your vehicle at this time.</span></p>
                </asp:Panel>
              
                <div class="powered"><img src="/img/valuation/cap.png"  alt="Cap Logo" class="img-responsive center-block"></div>
              </div><!-- Col End -->
                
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
