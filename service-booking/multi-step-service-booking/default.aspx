<%@ Page Language="vb" AutoEventWireup="false" CodeFile="default.aspx.vb" Inherits="ServiceBooking" %>
<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Service Booking")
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
      'pageType': 'Service Booking - Step 1'
    });

    window.bsk = {pageType: 'Service Booking - Step 1'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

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

    <main class="main mb-5" id="main">
      <div class="container">
        <div class="row">
          <div class="col-12">
            <form class="form-horizontal">
              <fieldset>
                <legend>Step One Your Vehicle</legend>

                <div class="mb-3 clearfix">
                  <label for="txtRegNo" class="col-sm-2 control-label">Your reg number <span class="required">*</span></label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtRegNo" MaxLength="7" runat="server" CssClass="reg form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvRegNo" runat="server" ErrorMessage="*Please enter your vehicle's registration number" ControlToValidate="txtRegNo" Display="Dynamic">
                      <div class="alert alert-danger" role="alert">
                        <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                        <span class="visually-hidden">Error:</span>
                        Please enter your Registration
                      </div>
                    </asp:RequiredFieldValidator>
                  </div>
                </div>

                <div class="mb-3 clearfix">
                  <label for="txtMileage" class="col-sm-2 control-label">Your current mileage <span class="required">*</span></label>
                  <div class="col-sm-10">
                    <asp:TextBox ID="txtMileage" runat="server" MaxLength="6" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMileage" runat="server" ErrorMessage="*Please enter your vehicle's current mileage" ControlToValidate="txtMileage" Display="Dynamic">
                      <div class="alert alert-danger" role="alert">
                        <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                        <span class="visually-hidden">Error:</span>
                        Please enter your vehicle's current mileage
                      </div>
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revMileage" runat="server" ControlToValidate="txtMileage" ErrorMessage="*Please enter only numbers for mileage" ValidationExpression="^\d+$" Display="Dynamic">
                      <div class="alert alert-danger" role="alert">
                        <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                        <span class="visually-hidden">Error:</span>
                        Please enter only numbers for mileage
                      </div>
                    </asp:RegularExpressionValidator>
                  </div>
                </div>

                <div class="mb-3 clearfix">
                  <div class="col-sm-offset-2 col-sm-10">
                    <asp:Button ID="btnRegNoLookup" runat="server" Text="Find My Car" CssClass="btn btn-primary" CausesValidation="true" />
                  </div>
                </div>
              </fieldset>


              <div id="divResults" runat="server" visible="false">
                <fieldset>
                  <legend>Is this your car?</legend>

                  <h4><asp:Label ID="lblReturnedCar" runat="server"></asp:Label></h4>

                  <div id="divNotFindMake" runat="server">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      We couldn't find a quote in our system for this particular vehicle, however we can still quote for servicing it if you <a href="/contact-us/?Enquiry_type=Service Booking">contact us here</a>.
                    </div>
                  </div>

                  <div id="divContinue" runat="server">
                    <div class="mb-3 clearfix">
                      <asp:Button ID="btnContinue" runat="server" Text="Continue to Step 2" CssClass="btn btn-primary" />
                    </div>
                  </div>

                </fieldset>
              </div>

            </form>
          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script>
    $('#txtRegNo').keypress(function( e ) {
    if(e.which === 32){
      return false;
    }
  });
  </script>
</body>
</html>