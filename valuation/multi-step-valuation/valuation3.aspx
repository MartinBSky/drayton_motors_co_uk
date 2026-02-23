<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation3.aspx.vb" Inherits="valuation3" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive" />
    <meta name="robots"
        content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': 'Multi-step Valuation - Step 3'
    });

    window.bsk = {pageType: 'Multi-step Valuation - Step 3'}
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:ParasolPage ID="ParasolPage"
            runat="server"
            DynamicLoad="True"
            PageType="Custom" />
        <%
      Dim pageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType

      If String.IsNullOrWhiteSpace(pageType) Then
          ParasolPage.CustomPageType = "CMS Page"
      Else
          If pageType.ToLower() = "custom" Then
              ParasolPage.CustomPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgeCustomPageType
          Else
              ParasolPage.DynamicPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType
          End If
      End if

      ParasolPage.TrackEvent()
    %>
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
                                <li class="breadcrumb-item active"
                                    aria-current="page"><%= _cogCmsPageFolder.Title %></li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
        <main class="main"
            id="main">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-lg-7">
                        <div class="progress-wrap step3">
                            <p>You are 2 steps away from your valuation</p>
                            <div class="valuation-progress progress">
                                <div class="valuation-progress__bar progress-bar"
                                    role="progressbar"
                                    style="width: 75%;"
                                    aria-valuenow="75"
                                    aria-valuemin="0"
                                    aria-valuemax="100"></div>
                            </div>
                        </div>
                        <div class="booking-summary">
                            <h2><strong>Your Car:</strong>
                                <asp:Literal ID="CarDetails"
                                    runat="server" />
                            </h2>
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
                                    <div class="col-12 mb-3">
                                        <label for="Dealership"
                                            class="multi-step-valuation-form-label form-label">Your preferred dealership <span class="required">*</span></label>
                                        <asp:DropDownList ID="Dealership"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control "></asp:DropDownList>
                                        <asp:RequiredFieldValidator ControlToValidate="Dealership"
                                            ID="RequiredFieldValidator0"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please choose an option for the above
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 col-md-4 mb-3">
                                        <label for="Title"
                                            class="multi-step-valuation-form-label form-label">Title <span class="required">*</span></label>
                                        <asp:DropDownList ID="Title"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control ">
                                            <asp:ListItem Value="">Please select</asp:ListItem>
                                            <asp:ListItem>Mr</asp:ListItem>
                                            <asp:ListItem>Mrs</asp:ListItem>
                                            <asp:ListItem>Miss</asp:ListItem>
                                            <asp:ListItem>Dr</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ControlToValidate="Title"
                                            ID="RequiredFieldValidator1"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please choose an option for the above
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 col-md-4 mb-3">
                                        <label for="FirstName"
                                            class="multi-step-valuation-form-label form-label">Your first name <span class="required">*</span></label>
                                        <asp:TextBox ID="FirstName"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control " />
                                        <asp:RequiredFieldValidator ControlToValidate="FirstName"
                                            ID="RequiredFieldValidator2"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please choose an option for the above
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 col-md-4 mb-3">
                                        <label for="LastName"
                                            class="multi-step-valuation-form-label form-label">Your last name <span class="required">*</span></label>
                                        <asp:TextBox ID="LastName"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control " />
                                        <asp:RequiredFieldValidator ControlToValidate="LastName"
                                            ID="RequiredFieldValidator5"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please choose an option for the above
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label for="EmailAddress"
                                            class="multi-step-valuation-form-label form-label">Your email address <span class="required">*</span></label>
                                        <asp:TextBox ID="EmailAddress"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control " />
                                        <asp:RequiredFieldValidator ControlToValidate="EmailAddress"
                                            ID="RequiredFieldValidator3"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter a valid email address
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label for="Daytime"
                                            class="multi-step-valuation-form-label form-label">Your telephone number <span class="required">*</span></label>
                                        <asp:TextBox ID="Daytime"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control " />
                                        <asp:RequiredFieldValidator ControlToValidate="Daytime"
                                            ID="RequiredFieldValidator4"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter a daytime telephone number
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label for="Evening"
                                            class="multi-step-valuation-form-label form-label">Your mobile number</label>
                                        <asp:TextBox ID="Evening"
                                            runat="server"
                                            CssClass="form-control" />
                                    </div>
                                    <div class="col-12 mb-3">
                                        <label for="Postcode"
                                            class="multi-step-valuation-form-label form-label">Your postcode <span class="required">*</span></label>
                                        <asp:TextBox ID="Postcode"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control " />
                                        <asp:RequiredFieldValidator ControlToValidate="Postcode"
                                            ID="RequiredFieldValidator6"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter your postcode
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <div class="mb-3">
                                            <div class="form-check">
                                                <input class="form-check-input"
                                                    type="checkbox"
                                                    ID="chkPost"
                                                    runat="server">
                                                <label for="chkPost"
                                                    class="form-check-label">Letter</label>
                                            </div>
                                            <div class="form-check">
                                                <input class="form-check-input"
                                                    type="checkbox"
                                                    ID="chkText"
                                                    runat="server">
                                                <label for="chkText"
                                                    class="form-check-label">SMS</label>
                                            </div>
                                            <div class="form-check">
                                                <input class="form-check-input"
                                                    type="checkbox"
                                                    ID="chkPhone"
                                                    runat="server">
                                                <label for="chkPhone"
                                                    class="form-check-label">Phone</label>
                                            </div>
                                            <div class="form-check">
                                                <input class="form-check-input"
                                                    type="checkbox"
                                                    ID="chkEmail"
                                                    runat="server">
                                                <label for="chkEmail"
                                                    class="form-check-label">Email</label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12 mb-3">
                                        <asp:LinkButton ID="DaPrev"
                                            runat="server"
                                            Text="&laquo; Go Back"
                                            cssClass="btn" />
                                        <asp:Button ID="DaNext"
                                            runat="server"
                                            Text="Get Valuation"
                                            class="btn btn-primary"
                                            ValidationGroup="a" />
                                    </div>
                                </div>
                            </fieldset>
                        </form>
                    </div>
                    <div class="col-12 col-lg-5">
                        <section class="section contact-us__dealers">
                            <COG:COGDealerRepeater_V2 ID="DealerLocation"
                                runat="server"
                                Template="/COGTemplates/Dealer/DealerLocationRepeater.ascx"
                                LoadOnPostBack="True"
                                DealersToInclude="8630" />
                        </section>
                    </div>
                </div>
            </div>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>