<%@ Page Language="vb" AutoEventWireup="false" CodeFile="default.aspx.vb" Inherits="_default" %>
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
      'pageType': 'Multi-step Valuation - Step 1'
    });

    window.bsk = {pageType: 'Multi-step Valuation - Step 1'}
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
                    <div class="col-12">
                        <div class="progress-wrap step1">
                            <p>You are 3 steps away from your valuation</p>
                            <div class="valuation-progress progress">
                                <div class="valuation-progress__bar progress-bar"
                                    role="progressbar"
                                    style="width: 25%;"
                                    aria-valuenow="25"
                                    aria-valuemin="0"
                                    aria-valuemax="100"></div>
                            </div>
                        </div>
                        <form class="form-horizontal">
                            <fieldset class="valuation step1">
                                <p>
                                    <asp:Literal ID="Start"
                                        runat="server"
                                        Text="Welcome to the #sitename# car valuation service. It's a simple 3-step process that will allow us to value your car. Please type the vehicle&rsquo;s registration number into the box below and then click continue."
                                        Visible="true" />
                                    <asp:Literal ID="FoundCar"
                                        runat="server"
                                        Text="Your car details are below, if they are correct then click continue."
                                        Visible="false" />
                                    <asp:Literal ID="NotFoundCar"
                                        runat="server"
                                        Text="Sorry, we couldn't find your car. Please fill in the form below to continue."
                                        Visible="false" />
                                </p>
                                <div class="mb-3 clearfix">
                                    <label for="Regno"
                                        class="col-sm-2 control-label">Registration number <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Regno"
                                            runat="server"
                                            CssClass="reg-plate "></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Regno"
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
                                                Please enter your vehicle's registration number
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr1"
                                    runat="server">
                                    <label for="Make"
                                        class="col-sm-2 control-label">Make <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Make"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Make"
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
                                                Please enter the make of your vehicle
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr2"
                                    runat="server">
                                    <label for="Model"
                                        class="col-sm-2 control-label">Model <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Model"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Model"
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
                                                Please enter the model of your vehicle
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr3"
                                    runat="server">
                                    <label for="Version"
                                        class="col-sm-2 control-label">Version <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Version"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Version"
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
                                                Please enter the version of your vehicle
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr4"
                                    runat="server">
                                    <label for="FuelField"
                                        class="col-sm-2 control-label">Fuel Type <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="FuelField"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="FuelField"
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
                                                Please enter the fuel type of your vehicle
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr5"
                                    runat="server">
                                    <label for="ManYear"
                                        class="col-sm-2 control-label">Year of manufacture <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="ManYear"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="ManYear"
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
                                                Please enter the year of your vehicle
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr6"
                                    runat="server">
                                    <label for="Engine"
                                        class="col-sm-2 control-label">Engine Size <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Engine"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Engine"
                                            ID="RequiredFieldValidator7"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter your vehicle's engine size
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr7"
                                    runat="server">
                                    <label for="Doors"
                                        class="col-sm-2 control-label">Number of doors <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Doors"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Doors"
                                            ID="RequiredFieldValidator8"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter the amount of doors your vehicle has
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr8"
                                    runat="server">
                                    <label for="Colour"
                                        class="col-sm-2 control-label">Colour <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Colour"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Colour"
                                            ID="RequiredFieldValidator9"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter your vehicle's colour
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix"
                                    id="tr9"
                                    runat="server">
                                    <label for="Transmission"
                                        class="col-sm-2 control-label">Transmission <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Transmission"
                                            runat="server"
                                            CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ControlToValidate="Transmission"
                                            ID="RequiredFieldValidator10"
                                            runat="server"
                                            ErrorMessage="Required"
                                            Display="Dynamic"
                                            ValidationGroup="a">
                                            <div class="alert alert-danger"
                                                role="alert">
                                                <span class="glyphicon glyphicon-exclamation-sign"
                                                    aria-hidden="true"></span>
                                                <span class="visually-hidden">Error:</span>
                                                Please enter your vehicle's transmission
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix">
                                    <div class="col-sm-offset-2 col-sm-10">
                                        <asp:LinkButton ID="DaPrev"
                                            runat="server"
                                            Text="&laquo; Go Back"
                                            cssClass="btn"
                                            Style="display: none;" />
                                        <asp:Button ID="DaNext"
                                            runat="server"
                                            Text="Continue"
                                            class="btn btn-primary"
                                            ValidationGroup="a" />
                                    </div>
                                </div>
                            </fieldset>
                        </form>
                    </div><!-- Col End -->
                </div><!-- Row End -->
            </div><!-- Container End -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>