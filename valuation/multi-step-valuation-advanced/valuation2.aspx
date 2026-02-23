<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation2.aspx.vb" Inherits="valuation2" %>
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
      'pageType': 'Multi-step Valuation - Step 2'
    });

    window.bsk = {pageType: 'Multi-step Valuation - Step 2'}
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
                    <div class="col-12">
                        <div class="progress-wrap step2">
                            <p>You are 2 steps away from your valuation</p>
                            <div class="progress">
                                <div class="progress-bar"
                                    role="progressbar"
                                    style="width: 50%;"
                                    aria-valuenow="50"
                                    aria-valuemin="0"
                                    aria-valuemax="100"></div>
                            </div>
                        </div>
                        <h1>Value My Car</h1>
                        <p>Below you will see the details of the car that matches your number plate. Please confirm that these details are correct and answer the remaining questions. When you've completed this, please click the continue button.</p>
                        <div class="booking-summary">
                            <h4><strong>Your Car:</strong>
                                <asp:Literal ID="CarDetails"
                                    runat="server" />
                            </h4>
                        </div>
                        <form class="form-horizontal">
                            <fieldset class="valuation step2">
                                <div class="mb-3 clearfix">
                                    <label for="MOT"
                                        class="col-sm-2 control-label">Does the car have an MOT? <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:dropdownlist ID="MOT"
                                            runat="server"
                                            CssClass="form-control">
                                            <asp:ListItem Value="">Please select</asp:ListItem>
                                            <asp:ListItem>MOT Not required</asp:ListItem>
                                            <asp:ListItem>MOT expired</asp:ListItem>
                                            <asp:ListItem>Under 1 month</asp:ListItem>
                                            <asp:ListItem>1 to 3 months</asp:ListItem>
                                            <asp:ListItem>3 to 6 months</asp:ListItem>
                                            <asp:ListItem>6 to 12 months</asp:ListItem>
                                        </asp:dropdownlist>
                                        <asp:RequiredFieldValidator ControlToValidate="MOT"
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
                                </div>
                                <div class="mb-3 clearfix">
                                    <label for="Mileage"
                                        class="col-sm-2 control-label">What is the current mileage? <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="Mileage"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control" />
                                        <asp:RequiredFieldValidator ControlToValidate="Mileage"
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
                                                Please enter your vehicle's mileage
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix">
                                    <label for="Owners"
                                        class="col-sm-2 control-label">How many previous owners? <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:dropdownlist ID="Owners"
                                            runat="server"
                                            CssClass="form-control">
                                            <asp:ListItem Value="">Please select</asp:ListItem>
                                            <asp:ListItem>Not Sure</asp:ListItem>
                                            <asp:ListItem>0</asp:ListItem>
                                            <asp:ListItem>1</asp:ListItem>
                                            <asp:ListItem>2</asp:ListItem>
                                            <asp:ListItem>3</asp:ListItem>
                                            <asp:ListItem>4</asp:ListItem>
                                            <asp:ListItem>5 or more</asp:ListItem>
                                        </asp:dropdownlist>
                                        <asp:RequiredFieldValidator ControlToValidate="Owners"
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
                                                Please choose an option for the above
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix">
                                    <label for="ServiceHistory"
                                        class="col-sm-2 control-label">Does it have any service history? <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:dropdownlist ID="ServiceHistory"
                                            runat="server"
                                            CssClass="form-control">
                                            <asp:ListItem Value="">Please select</asp:ListItem>
                                            <asp:ListItem>Full service history</asp:ListItem>
                                            <asp:ListItem>Part service history</asp:ListItem>
                                            <asp:ListItem>None</asp:ListItem>
                                            <asp:ListItem>First service not yet due</asp:ListItem>
                                        </asp:dropdownlist>
                                        <asp:RequiredFieldValidator ControlToValidate="ServiceHistory"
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
                                                Please choose an option for the above
                                            </div>
                                        </asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="mb-3 clearfix">
                                    <label for="finance"
                                        class="col-sm-2 control-label">Is there any outstanding finance? <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:dropdownlist ID="finance"
                                            runat="server"
                                            CssClass="form-control">
                                            <asp:ListItem Value="">Please select</asp:ListItem>
                                            <asp:ListItem>Yes</asp:ListItem>
                                            <asp:ListItem>No</asp:ListItem>
                                        </asp:dropdownlist>
                                        <asp:RequiredFieldValidator ControlToValidate="finance"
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
                                </div>
                                <div class="mb-3 clearfix">
                                    <label for="options"
                                        class="col-sm-2 control-label">Please list any factory-fitted options e.g. alloy wheels or metallic paint:</label>
                                    <div class="col-sm-10">
                                        <asp:TextBox ID="options"
                                            runat="server"
                                            TextMode="MultiLine"
                                            Rows="5"
                                            CssClass="form-control" />
                                    </div>
                                </div>
                                <div class="mb-3 clearfix">
                                    <div class="col-sm-offset-2 col-sm-10">
                                        <asp:LinkButton ID="DaPrev"
                                            runat="server"
                                            Text="&laquo; Go Back"
                                            cssClass="btn" />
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