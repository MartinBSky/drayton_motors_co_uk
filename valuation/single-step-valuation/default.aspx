<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Valuation.aspx.vb"
Inherits="ServiceBooking" %>
<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation")
</script>
<!DOCTYPE html>
<!--[if lt IE 7]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9]><html class="ie ie9 no-js" lang="en"><![endif]-->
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
        pageType: "Single Step Valuation",
      });

      window.bsk = {pageType: 'Single Step Valuation'}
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
        <main class="main"
            id="main">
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
            <div class="container">
                <div class="row">
                    <div class="col-12 mb-2 col-md-7">
                        <form class="form single-step-valuation-form">
                            <asp:Panel id="pnlStep1"
                                runat="server">
                                <fieldset class="mb-5">
                                    <div class="row">
                                        <legend class="col-12 mb-2">
                                            <h2>Tell Us About Your Car</h2>
                                        </legend>
                                        <div class="col-12 mb-2">
                                            <label for="txtRegNo"
                                                class="form-label">Registration <span class="required">*</span>
                                            </label>
                                            <div class="single-step-valuation-form__reg-lookup">
                                                <asp:TextBox ID="txtRegNo"
                                                    runat="server"
                                                    CssClass="input reg-plate reg-plate--inline reg-plate--transparent"></asp:TextBox>
                                                <asp:Button ID="btnRegNoLookup"
                                                    runat="server"
                                                    Text="Look Up Reg"
                                                    CausesValidation="true"
                                                    ValidationGroup="vgRegNoLookup"
                                                    CssClass="btn btn-primary" />
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvRegNo"
                                                runat="server"
                                                ErrorMessage="*Please enter your vehicle's registration number"
                                                ControlToValidate="txtRegNo"
                                                ValidationGroup="vgRegNoLookup"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter your vehicle's registration number
                                                </div>
                                            </asp:RequiredFieldValidator>
                                            <asp:RequiredFieldValidator ID="rfvRegNo2"
                                                runat="server"
                                                ErrorMessage="*Please enter your vehicle's registration number"
                                                ControlToValidate="txtRegNo"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter your vehicle's registration number
                                                </div>
                                            </asp:RequiredFieldValidator>
                                            <asp:Label ID="lblRegNotFound"
                                                runat="server"
                                                Visible="false"
                                                Text="*Unfortunately we couldn't find your vehicle in our system. Please complete your vehicle's details below"
                                                ForeColor="Red"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="visually-hidden">Error:</span>
                                                    Unfortunately we couldn't find your vehicle in our
                                                    system. Please complete your vehicle's details
                                                    below
                                                </div>
                                            </asp:Label>
                                        </div>
                                        <div class="col-12 mb-2 col-md-4 mb-2">
                                            <label for="txtMake"
                                                class="form-label">Make <span class="required">*</span></label>
                                            <asp:TextBox ID="txtMake"
                                                runat="server"
                                                CssClass="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvMake"
                                                runat="server"
                                                ErrorMessage="*Please enter the make of your vehicle"
                                                ControlToValidate="txtMake"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="glyphicon glyphicon-exclamation-sign"
                                                        aria-hidden="true"></span>
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter the make of your vehicle
                                                </div>
                                            </asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-12 mb-2 col-md-4 mb-2">
                                            <label for="txtModel"
                                                class="form-label">Model <span class="required">*</span></label>
                                            <asp:TextBox ID="txtModel"
                                                runat="server"
                                                CssClass="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvModel"
                                                runat="server"
                                                ErrorMessage="*Please enter the model of your vehicle"
                                                ControlToValidate="txtModel"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="glyphicon glyphicon-exclamation-sign"
                                                        aria-hidden="true"></span>
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter the model of your vehicle
                                                </div>
                                            </asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-12 mb-2 col-md-4 mb-2">
                                            <label for="txtYear"
                                                class="form-label">Year <span class="required">*</span></label>
                                            <asp:TextBox ID="txtYear"
                                                runat="server"
                                                CssClass="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvYear"
                                                runat="server"
                                                ErrorMessage="*Please enter the year of your vehicle"
                                                ControlToValidate="txtYear"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="glyphicon glyphicon-exclamation-sign"
                                                        aria-hidden="true"></span>
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter the year of your vehicle
                                                </div>
                                            </asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <label for="txtFuel"
                                                class="form-label">Fuel type <span class="required">*</span></label>
                                            <asp:TextBox ID="txtFuel"
                                                runat="server"
                                                CssClass="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvFuel"
                                                runat="server"
                                                ErrorMessage="*Please enter the fuel type of your vehicle"
                                                ControlToValidate="txtFuel"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="glyphicon glyphicon-exclamation-sign"
                                                        aria-hidden="true"></span>
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter the fuel type of your vehicle
                                                </div>
                                            </asp:RequiredFieldValidator>
                                        </div>
                                        <div class="mb-2">
                                            <label for="txtMileage"
                                                class="form-label">Mileage <span class="required">*</span></label>
                                            <asp:TextBox ID="txtMileage"
                                                runat="server"
                                                CssClass="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvMileage"
                                                runat="server"
                                                ErrorMessage="*Please enter your vehicle's mileage"
                                                ControlToValidate="txtMileage"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="glyphicon glyphicon-exclamation-sign"
                                                        aria-hidden="true"></span>
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter your vehicle's mileage
                                                </div>
                                            </asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="revMileage"
                                                runat="server"
                                                ControlToValidate="txtMileage"
                                                ErrorMessage="*Please enter only numbers for mileage"
                                                ValidationExpression="^\d+$"
                                                Display="Dynamic">
                                                <div class="alert alert-danger"
                                                    role="alert">
                                                    <span class="glyphicon glyphicon-exclamation-sign"
                                                        aria-hidden="true"></span>
                                                    <span class="visually-hidden">Error:</span>
                                                    Please enter only numbers for mileage
                                                </div>
                                            </asp:RegularExpressionValidator>
                                        </div>
                                    </div>
                                </fieldset>
                                <fieldset class="mb-5">
                                    <legend>
                                        <h2>Vehicle you are interested in</h2>
                                    </legend>
                                    <div class="mb-3">
                                        <label for="txtInterested"
                                            class="form-label">Vehicle information</label>
                                        <asp:TextBox ID="txtInterested"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                    </div>
                                </fieldset>
                                <fieldset class="mb-5">
                                    <div class="row">
                                        <legend class="col-12 mb-2">
                                            <h2>Tell Us About You</h2>
                                        </legend>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="ddlTitle"
                                                    class="form-label">Your title</label>
                                                <asp:DropDownList ID="ddlTitle"
                                                    runat="server"
                                                    CssClass="form-control">
                                                    <asp:ListItem Value="">Please select</asp:ListItem>
                                                    <asp:ListItem>Mr</asp:ListItem>
                                                    <asp:ListItem>Mrs</asp:ListItem>
                                                    <asp:ListItem>Miss</asp:ListItem>
                                                    <asp:ListItem>Dr</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="mb-3">
                                                <label for="txtForename"
                                                    class="form-label">Your forename</label>
                                                <asp:TextBox ID="txtForename"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                            </div>
                                            <div class="mb-3">
                                                <label for="txtForename"
                                                    class="form-label">Your surname <span class="required">*</span></label>
                                                <asp:TextBox ID="txtSurname"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvSurname"
                                                    runat="server"
                                                    ErrorMessage="*Please enter your surname"
                                                    ControlToValidate="txtSurname"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter your surname
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="txtPostCode"
                                                    class="form-label">Your postcode
                                                    <span class="required">*</span></label>
                                                <asp:TextBox ID="txtPostCode"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvPostCode"
                                                    runat="server"
                                                    ErrorMessage="*Please enter your post code"
                                                    ControlToValidate="txtPostCode"
                                                    ValidationGroup="vgPostCodeLookup"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter your post code
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                                <asp:RequiredFieldValidator ID="rfvPostCode2"
                                                    runat="server"
                                                    ErrorMessage="*Please enter your post code"
                                                    ControlToValidate="txtPostCode"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter your post code
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <asp:Button ID="btnPostCodeLookup"
                                                    runat="server"
                                                    Text="Find Address"
                                                    CausesValidation="true"
                                                    ValidationGroup="vgPostCodeLookup"
                                                    CssClass="btn btn-primary" />
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="lbAddresses"
                                                    class="form-label">Your address</label>
                                                <asp:ListBox ID="lbAddresses"
                                                    runat="server"
                                                    Height="100px"
                                                    CssClass="form-control"></asp:ListBox>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="txtAddress1"
                                                    class="form-label">Address line 1
                                                    <span class="required">*</span></label>
                                                <asp:TextBox ID="txtAddress1"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvAddress1"
                                                    runat="server"
                                                    ErrorMessage="*Please enter the first line of your address"
                                                    ControlToValidate="txtAddress1"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter the first line of your address
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="txtAddress2"
                                                    class="form-label">Address line 2</label>
                                                <asp:TextBox ID="txtAddress2"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-6 mb-2">
                                            <div class="mb-3">
                                                <label for="txtTown"
                                                    class="form-label">Town</label>
                                                <asp:TextBox ID="txtTown"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-6 mb-2">
                                            <div class="mb-3">
                                                <label for="txtCounty"
                                                    class="form-label">County</label>
                                                <asp:TextBox ID="txtCounty"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="txtTelephone"
                                                    class="form-label">Telephone <span class="required">*</span></label>
                                                <asp:TextBox ID="txtTelephone"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvTelephone"
                                                    runat="server"
                                                    ErrorMessage="*Please enter your telephone number"
                                                    ControlToValidate="txtTelephone"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter your telephone number
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="txtEmail"
                                                    class="form-label">Email address
                                                    <span class="required">*</span></label>
                                                <asp:TextBox ID="txtEmail"
                                                    runat="server"
                                                    CssClass="form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator id="rfvEmail"
                                                    runat="server"
                                                    ErrorMessage="*Please enter your email address"
                                                    ControlToValidate="txtEmail"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter your email address
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="revEmail"
                                                    runat="server"
                                                    ErrorMessage="*Please enter a valid email address"
                                                    ControlToValidate="txtEmail"
                                                    ValidationExpression="^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please enter a valid email address
                                                    </div>
                                                </asp:RegularExpressionValidator>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <label for="ddlDealers"
                                                    class="form-label">Your preferred branch
                                                    <span class="required">*</span></label>
                                                <asp:DropDownList ID="ddlDealers"
                                                    runat="server"
                                                    CssClass="form-control"></asp:DropDownList>
                                                <asp:RequiredFieldValidator id="rfvDealers"
                                                    runat="server"
                                                    ErrorMessage="*Please choose your preferred branch"
                                                    InitialValue="0"
                                                    ControlToValidate="ddlDealers"
                                                    Display="Dynamic">
                                                    <div class="alert alert-danger"
                                                        role="alert">
                                                        <span class="glyphicon glyphicon-exclamation-sign"
                                                            aria-hidden="true"></span>
                                                        <span class="visually-hidden">Error:</span>
                                                        Please choose your preferred branch
                                                    </div>
                                                </asp:RequiredFieldValidator>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-2">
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
                                            </>
                                        </div>
                                        <div class="col-12 mb-2">
                                            <div class="mb-3">
                                                <asp:Button ID="btnSubmit"
                                                    runat="server"
                                                    Text="Send"
                                                    CSSClass="btn btn-primary" />
                                            </div>
                                        </div>
                                    </div>
                                </fieldset>
                            </asp:Panel>
                        </form>
                    </div>
                    <div class="col-12 mb-2 col-md-5">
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