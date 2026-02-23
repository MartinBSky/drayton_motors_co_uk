<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Van Valuation")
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
          <% 
          If Not String.IsNullOrEmpty(_cogCmsPageFolder.Grid) Then
            Response.Write(_cogCmsPageFolder.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
          End If
          %>
        </div>
                
        <div class="container"> 
          < class="row">
            <div class="col-12">
              <div class="cap-valuation-form">                   
                  <asp:Panel ID="lookup" runat="server">
                    <fieldset>
                      <legend>
                        <h2>
                          Your Vehicle
                        </h2>
                      </legend>
                      <div class="mb-3">
                        <label for="regNumber" class="form-label">Registration <span class="required">*</span></label>
                        <COG:CarWebTextBox 
                          ID="regNumber"
                          runat="server"
                          DataField="VehicleRegNumber"
                          Required="true"
                          CssClass="reg-plate reg-plate--transparent"
                        />
                      </div>
                      
                      <div class="mb-3">
                        <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Find My Vehicle Click']);">
                          <COG:CarWebRegLookup 
                            ID="regLookup"
                            runat="server"
                            SuccessPanel="success"
                            FailurePanel="failure"
                            NoValuationPanel="noValuation"
                            TimeoutPanel="timeout"
                            Timeout="1500"
                            Text="Find My Vehicle"
                            Mode="ForValuation"
                            CssClass="btn btn-primary"
                          />
                        </span>
                      </div>
                    </fieldset>
                  </asp:Panel>
                    
                  <asp:Panel ID="success" runat="server">
                    <fieldset>
                      <legend>
                        <h3>
                          Your Vehicle
                        </h3>
                      </legend>
                      
                      <div class="card">
                        <COG:CarWebImage 
                          ID="cwi1"
                          runat="server"
                          CssClass="img-responsive"
                        />
                        <table>
                          <tbody>
                            <tr>
                              <th>Make</th>
                              <td>
                                <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMake"></COG:CarWebDataFieldLiteral>
                              </td>
                            </tr>
                            <tr>
                              <th>Model</th>
                              <td>
                                <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleModel"></COG:CarWebDataFieldLiteral>
                              </td>
                            </tr>
                            <tr>
                              <th>Version</th>
                              <td>
                                <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleVersion"></COG:CarWebDataFieldLiteral>
                              </td>
                            </tr>
                            <tr>
                              <th>Body Type</th>
                              <td>
                                <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleBodyType"></COG:CarWebDataFieldLiteral>
                              </td>
                            </tr>
                            <tr>
                              <th>Fuel Type</th>
                              <td>
                                <COG:CarWebDataFieldLiteral runat="server" DataField="VehicleFuelType"></COG:CarWebDataFieldLiteral>
                              </td>
                            </tr>
                          </tbody>
                        </table>
                        <a class="btn btn-primary" href="">Is this the wrong vehicle?</a>
                        <!--<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMOTExpiryDate"></COG:CarWebDataFieldLiteral>-->
                      </div>

                      
                      <div class="mb-3">
                        <label 
                          for="mileage" 
                          class="form-label"
                          >Mileage <span class="required">*</span>
                        </label>
                        <COG:ValuationTextBox 
                          ID="mileage"
                          runat="server"
                          DataField="VehicleMileage"
                          Placeholder="Mileage"
                          Required="true"
                          MinValue="1"
                          CssClass="form-control"
                        />
                      </div>
                    </fieldset>

                    <fieldset>
                      <legend>
                        <h3>
                          Your Details
                        </h3>
                      </legend>
                      
                      <div class="row">
                        <div class="col-12 col-lg-2">
                          <div class="mb-3">
                            <label
                              for="title"
                              class="form-label"
                              >Title
                            </label>
                            <COG:CustomerContactDropDown 
                              ID="title" 
                              runat="server" 
                              DataField="ContactTitle" 
                              DefaultOptionText="Please select..." 
                              DropDownValues="Mr,Mrs,Miss" 
                              Required="true" 
                              CssClass="form-control "
                            />				
                          </div>
                        </div>
                        
                        <div class="col-12 col-lg-5">
                          <div class="mb-3">
                            <label for="firstname" class="form-label">First Name <span class="required">*</span></label>
                            <COG:CustomerContactTextBox 
                              ID="firstname" 
                              runat="server" 
                              DataField="ContactFirstName" 
                              Placeholder="First name" 
                              Required="true" 
                              CssClass="form-control"
                            />
                          </div>
                        </div>
                        
                        <div class="col-12 col-lg-5">
                          <div class="mb-3">
                            <label for="lastname" class="form-label">Last Name <span class="required">*</span></label>
                            <COG:CustomerContactTextBox 
                              ID="lastname"
                              runat="server"
                              DataField="ContactLastName"
                              Placeholder="Last name"
                              Required="true"
                              CssClass="form-control"
                            />
                          </div>
                        </div>
                        
                        <div class="col-12 col-lg-6">
                          <div class="mb-3">
                            <label for="email" class="form-label">Email <span class="required">*</span></label>	
                            <COG:CustomerContactTextBox 
                              ID="email"
                              runat="server"
                              DataField="ContactEmailAddress"
                              Placeholder="We'll send your valuation direct to your inbox"
                              ValidatorType="email"
                              Required="true"
                              CssClass="form-control"
                            />
                          </div>
                        </div>
                        
                        <div class="col-12 col-lg-6">
                          <div class="mb-3">
                            <label for="tel" class="form-label">Phone <span class="required">*</span></label>
                            <COG:CustomerContactTextBox 
                              ID="tel"
                              runat="server"
                              DataField="ContactTelNumber"
                              Placeholder="In case we have any questions"
                              Required="true"
                              CssClass="form-control"
                            />
                          </div>
                        </div>
                        
                        <div class="col-12">
                          <div class="mb-3">
                            <label for="dealerid" class="form-label">Nearest Branch <span class="required">*</span></label>
                            <COG:DealerSelect
                              ID="dealerid"
                              runat="server"
                              CssClass="form-control"
                              SortBy="NameAsc"
                              DefaultOptionText="Which dealership would you like to talk to?"
                              Required="true"
                            ></COG:DealerSelect>
                          </div>
                        </div>

                        <div class="col-12">
                          <div class="whole">
                            <COG:ServerSideValidationErrorsList ID="errors2" runat="server"></COG:ServerSideValidationErrorsList>
                          </div>
                        </div>

                        <div class="col-12">
                          <div class="mb-3">
                            <p>Please select all the methods by which you are happy to be contacted in future:</p>
                            <div class="form-field">
                              <div class="form-check form-check">
                                <label class="form-check-label" for="opt_in_post">Post</label>
                                <COG:CustomerContactOptIn
                                  ID="opt_in_post"
                                  runat="server"
                                  Type="Post"
                                  CssClass="form-check-input"
                                ></COG:CustomerContactOptIn> 
                              </div>
                              <div class="form-check form-check">
                                <label class="form-check-label" for="opt_in_email">Email</label>
                                <COG:CustomerContactOptIn
                                  ID="opt_in_email"
                                  runat="server"
                                  Type="Email"
                                  CssClass="form-check-input"
                                ></COG:CustomerContactOptIn>
                              </div>
                              <div class="form-check form-check">
                                <label class="form-check-label" for="opt_in_text">SMS</label>
                                <COG:CustomerContactOptIn
                                  ID="opt_in_text"
                                  runat="server"
                                  Type="SMS"
                                  CssClass="form-check-input"
                                ></COG:CustomerContactOptIn>
                              </div>
                              <div class="form-check form-check">
                                <label class="form-check-label" for="opt_in_phone">Phone</label>
                                <COG:CustomerContactOptIn
                                  ID="opt_in_phone"
                                  runat="server"
                                  Type="Phone"
                                  CssClass="form-check-input"
                                ></COG:CustomerContactOptIn>
                              </div>
                            </div>
                          </div>
                        </div>

                        <div class="col-12 mb-3">
                          <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Get My Valuation Click']);">
                            <COG:ValuationGetValuation runat="server" SendFailedPageUrl="/valuation/cap-valuation/error/default.aspx" ThankYouPageUrl="/valuation/cap-valuation/thankyou/default.aspx" Text="Get My Valuation" CssClass="btn btn-primary" SendToBlueskyLMS="true" >
                              <COG:DealerToCustomerEmailParams ID="cep3" runat="server" EmailSubject="Your Car Valuation" EmailTemplate="/valuation/cap-valuation/ToCustomer.htm" />
                              <COG:CustomerToDealerEmailParams ID="dep3" runat="server" EmailSubject="New Valuation Request" EmailTemplate="/valuation/cap-valuation/ToDealer.htm" EnquiryType="Valuation Request" EnquiryTarget="Dealer" />
                            </COG:ValuationGetValuation>
                          </span>
                        </div>
                      </div>
                    </fieldset>	
                  </asp:Panel>
                    
                  <asp:Panel ID="failure" runat="server">
                    <p><strong class="alert alert-warning">Sorry, we couldn't find your vehicle's details.</strong></p>
                  </asp:Panel>

                  <asp:Panel ID="timeout" runat="server">
                    <p><strong class="alert alert-warning">Sorry, we can't check your vehicle's details at this time.</strong></p>
                  </asp:Panel>

                  <asp:Panel ID="noValuation" runat="server">
                    <p><span class="alert alert-danger">Unfortunately we cannot provide an instant valuation for your vehicle at this time.</span></p>
                  </asp:Panel>
                    
                  <div class="powered">
                    <img src="/assets/img/valuation/cap.png" alt="Cap Logo" class="img-responsive center-block">
                  </div>
                </div>
              </div> 
            </div>
          </div>
        </div>

      </ContentTemplate>
      </asp:UpdatePanel>
            
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
