<%@ Page Language="vb" AutoEventWireup="false" CodeFile="servicebooking3.aspx.vb" Inherits="ServiceBooking3" %>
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
      'pageType': 'Service Booking - Step 3'
    });

    window.bsk = {pageType: 'Service Booking - Step 3'}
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
					<div class="col-12">
						<form class="form-horizontal">
							<fieldset>
								<legend>Summary</legend>   

								<p><label>Your reg number:
									<asp:Label ID="lblRegNo" runat="server"></asp:Label></label></p>

								<p><label>Your car:
								<asp:Label ID="lblCar" runat="server"></asp:Label></label></p>

								<p><label>Your car's mileage:
								<asp:Label ID="lblMileage" runat="server"></asp:Label></label></p>

								<p><label>Your service:
								<asp:Label ID="lblService" runat="server"></asp:Label></label></p>

								<p><label>Your chosen extras:
								<asp:Label ID="lblExtras" runat="server"></asp:Label></label></p>

								<p><label>Your comments:
								<asp:Label ID="lblComments" runat="server"></asp:Label></label></p>

								<p><label>Your chosen location:
								<asp:Label ID="lblLocation" runat="server"></asp:Label></label></p>

								<p><label>Your service date:
								<asp:Label ID="lblDate" runat="server"></asp:Label></label></p>

								<p><label>Your total price:
								<asp:Label ID="lblTotalPrice" runat="server"></asp:Label></label></p>

								<p><label>Your online price, with 5% saving:
								<strong class="online-price"><asp:Label ID="lblOnlinePrice" runat="server"></asp:Label></strong></label></p>
							</fieldset>
                        	
							<fieldset>
								<legend>Your personal details</legend>  
                        
								<div class="mb-3 clearfix">
									<label for="ddlTitle" class="col-sm-2 control-label">Your title</label>
									<div class="col-sm-10">
										<asp:DropDownList ID="ddlTitle" runat="server" CssClass="form-control">
											<asp:ListItem Value="">Please select</asp:ListItem>
											<asp:ListItem>Mr</asp:ListItem>
											<asp:ListItem>Mrs</asp:ListItem>
											<asp:ListItem>Miss</asp:ListItem>
											<asp:ListItem>Dr</asp:ListItem>
										</asp:DropDownList></label>					
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtForename" class="col-sm-2 control-label">Your forename</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtForename" runat="server" CssClass="form-control"></asp:TextBox>		
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtSurname" class="col-sm-2 control-label">Your surname</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtSurname" runat="server" CssClass="form-control"></asp:TextBox>		
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtPostCode" class="col-sm-2 control-label">Your postcode <span class="required">*</span></label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtPostCode" runat="server" CssClass="form-control"></asp:TextBox>	
										<asp:requiredfieldvalidator id="rfvPostCode" runat="server" ErrorMessage="*Please enter your post code" ControlToValidate="txtPostCode" Display="Dynamic" ValidationGroup="PostCode">
											<div class="alert alert-danger" role="alert">
												<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
												<span class="visually-hidden">Error:</span>
												Please enter your postcode
											</div>
										</asp:RequiredFieldValidator>	
									</div>
								</div>
                        		
								<div class="mb-3 clearfix">
									<div class="col-sm-offset-2 col-sm-10">
										<asp:Button ID="btnPostCodeLookup" runat="server" Text="Find My Address" CssClass="btn btn-primary" ValidationGroup="PostCode"/>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="lbAddresses" class="col-sm-2 control-label">Your address</label>
									<div class="col-sm-10">
										<asp:ListBox ID="lbAddresses" runat="server" Height="100px" CssClass="form-control"></asp:ListBox>
										<div id="trAddressResults" runat="server" visible="false">
											<label>Your address:
											<span class="notes">*Please select</span>
											</label>
										</div>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtAddress1" class="col-sm-2 control-label">Your address <span class="required">*</span></label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtAddress1" runat="server" CssClass="form-control"></asp:TextBox>
										<asp:requiredfieldvalidator id="rfvAddress1" runat="server" ErrorMessage="*Please enter your address" ControlToValidate="txtAddress1" Display="Dynamic">
											<div class="alert alert-danger" role="alert">
												<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
												<span class="visually-hidden">Error:</span>
												Please enter your address
											</div>
										</asp:RequiredFieldValidator>	
									</div>
								</div>
                        		
								<div class="mb-3 clearfix">
									<label for="txtAddress2" class="col-sm-2 control-label">Address line 2</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtAddress2" runat="server" CssClass="form-control"></asp:TextBox>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtAddress3" class="col-sm-2 control-label">Address line 3</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtAddress3" runat="server" CssClass="form-control"></asp:TextBox>
									</div>
								</div>
                       
								<div class="mb-3 clearfix">
									<label for="txtAddress4" class="col-sm-2 control-label">Address line 4</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtAddress4" runat="server" CssClass="form-control"></asp:TextBox>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtTown" class="col-sm-2 control-label">Town</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtTown" runat="server" CssClass="form-control"></asp:TextBox>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtCounty" class="col-sm-2 control-label">County</label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtCounty" runat="server" CssClass="form-control"></asp:TextBox>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtTelephone" class="col-sm-2 control-label">Your telephone number <span class="required">*</span></label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtTelephone" runat="server" CssClass="form-control"></asp:TextBox>
										<asp:requiredfieldvalidator id="rfvTelephone" runat="server" ErrorMessage="*Please enter your telephone number" ControlToValidate="txtTelephone" Display="Dynamic">
											<div class="alert alert-danger" role="alert">
												<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
												<span class="visually-hidden">Error:</span>
												Please enter your telephone number
											</div>
										</asp:RequiredFieldValidator>
									</div>
								</div>
                        
								<div class="mb-3 clearfix">
									<label for="txtEmail" class="col-sm-2 control-label">Your email address <span class="required">*</span></label>
									<div class="col-sm-10">
										<asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
										<asp:requiredfieldvalidator id="rfvEmail" runat="server" ErrorMessage="*Please enter your email address" ControlToValidate="txtEmail" Display="Dynamic">
											<div class="alert alert-danger" role="alert">
												<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
												<span class="visually-hidden">Error:</span>
												Please enter your email address
											</div>
										</asp:RequiredFieldValidator>
										<asp:RegularExpressionValidator ID="revEmail" runat="server" ErrorMessage="*Please enter a valid email address" ControlToValidate="txtEmail" ValidationExpression="^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$" Display="Dynamic">
											<div class="alert alert-danger" role="alert">
												<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
												<span class="visually-hidden">Error:</span>
												Please enter a valid email address
											</div>
										</asp:RegularExpressionValidator>
									</div>
								</div>
                       
								<div class="mb-3 clearfix">
									<div class="col-sm-offset-2 col-sm-10">
										<asp:Button ID="btnPayOnline" runat="server" Text="Pay Online" CssClass="btn btn-default" />
										<asp:Button ID="btnEmailDetails" runat="server" Text="Pay On The Day" CssClass="btn btn-primary" />
										<p><small>Any online bookings paid for in advance will be refunded in full as long as cancellations are received at least 24 hours in advance, any cancellations made after this time will only be 50% refunded or can be rebooked for an alternative date.</small></p>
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