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
                        <div class="progress-wrap step3">
                            <p>You are 1 step away from your valuation</p>
                            <div class="progress">
                                <div class="progress-bar"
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
                        <p>To help us quote as accurately as we can, could you please describe your car's current condition.<br>
                            If you want to, you can upload up to 5 photos of your car to give us the best possible idea of its condition. Large images can take a while to upload, depending on your internet connection.</p>
                        <form class="form-horizontal">
                            <fieldset class="valuation step3">
                                <div class="mb-3 clearfix">
                                    <label for="Condition"
                                        class="col-sm-2 control-label">How would you describe the car's condition? <span class="required">*</span></label>
                                    <div class="col-sm-10">
                                        <asp:DropDownList ID="Condition"
                                            runat="server"
                                            required="true"
                                            CssClass="form-control">
                                            <asp:ListItem Value="">Please select</asp:ListItem>
                                            <asp:ListItem>10 - Excellent</asp:ListItem>
                                            <asp:ListItem>9</asp:ListItem>
                                            <asp:ListItem>8</asp:ListItem>
                                            <asp:ListItem>7</asp:ListItem>
                                            <asp:ListItem>6</asp:ListItem>
                                            <asp:ListItem>5 - Average</asp:ListItem>
                                            <asp:ListItem>4</asp:ListItem>
                                            <asp:ListItem>3</asp:ListItem>
                                            <asp:ListItem>2</asp:ListItem>
                                            <asp:ListItem>1</asp:ListItem>
                                            <asp:ListItem>0 - Poor</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ControlToValidate="Condition"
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
                                    <label class="col-sm-2 control-label">You can upload photos too <br>(Please use images no larger than 1MB each)</label>
                                    <div class="col-sm-10">
                                        <asp:FileUpload ID="image1"
                                            runat="server"
                                            class="upload form-control" />
                                        <asp:FileUpload ID="image2"
                                            runat="server"
                                            class="upload form-control" />
                                        <asp:FileUpload ID="image3"
                                            runat="server"
                                            class="upload form-control" />
                                        <asp:FileUpload ID="image4"
                                            runat="server"
                                            class="upload form-control" />
                                        <asp:FileUpload ID="image5"
                                            runat="server"
                                            class="upload form-control" />
                                        <asp:FileUpload ID="image6"
                                            runat="server"
                                            class="upload form-control" />
                                        <div class="alert alert-warning"
                                            role="alert">
                                            <span class="glyphicon glyphicon-exclamation-sign"
                                                aria-hidden="true"></span>
                                            <span class="visually-hidden">Error:</span>
                                            We like to see clear, crisp photos, but they don't have to be too big - don't forget, the bigger they are, the longer they will take to upload! A 1MB photo could be over 3000 pixels wide, but we would be happy with anything around 1000 pixels across.
                                        </div>
                                    </div>
                                </div>
                                <h4>Please specify any damaged areas:</h4>
                                <asp:UpdatePanel ID="UpdatePanel1"
                                    runat="server"
                                    UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="mb-3 clearfix">
                                            <label for="DamageArea"
                                                class="col-sm-2 control-label">Damaged Area</label>
                                            <div class="col-sm-10">
                                                <asp:DropDownList ID="DamageArea"
                                                    runat="server"
                                                    AutoPostBack="true"
                                                    CssClass="form-control">
                                                    <asp:ListItem Value=" "
                                                        Text="Please Select"
                                                        Selected="True" />
                                                    <asp:ListItem>Front Bumper</asp:ListItem>
                                                    <asp:ListItem>Headlights</asp:ListItem>
                                                    <asp:ListItem>Front Wing</asp:ListItem>
                                                    <asp:ListItem>Bonnet</asp:ListItem>
                                                    <asp:ListItem>Front Doors</asp:ListItem>
                                                    <asp:ListItem>Rear Doors</asp:ListItem>
                                                    <asp:ListItem>Glass</asp:ListItem>
                                                    <asp:ListItem>Roof</asp:ListItem>
                                                    <asp:ListItem>Rear Wing</asp:ListItem>
                                                    <asp:ListItem>Boot</asp:ListItem>
                                                    <asp:ListItem>Rear Lights</asp:ListItem>
                                                    <asp:ListItem>Rear Bumper</asp:ListItem>
                                                    <asp:ListItem>Wheels & Tyres</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="mb-3 clearfix">
                                            <label for="DamageType"
                                                class="col-sm-2 control-label">Type of Damage</label>
                                            <div class="col-sm-10">
                                                <asp:DropDownList ID="DamageType"
                                                    runat="server"
                                                    CssClass="form-control">
                                                    <asp:ListItem Value=" "
                                                        Text="Please Select"
                                                        Selected="True" />
                                                    <asp:ListItem>Small Dent</asp:ListItem>
                                                    <asp:ListItem>Large Dent</asp:ListItem>
                                                    <asp:ListItem>Small Scratch</asp:ListItem>
                                                    <asp:ListItem>Large Scratch</asp:ListItem>
                                                    <asp:ListItem>Rust</asp:ListItem>
                                                    <asp:ListItem>Crack</asp:ListItem>
                                                    <asp:ListItem>Kerb Mark</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="mb-3 clearfix"
                                            id="AddDamagewrap">
                                            <div class="col-sm-offset-2 col-sm-10">
                                                <asp:Button ID="AddDamage"
                                                    runat="server"
                                                    Text="Add"
                                                    class="btn btn-primary" />
                                            </div>
                                        </div>
                                        <div class="mb-3 clearfix">
                                            <div class="col-sm-offset-2 col-sm-10">
                                                <ul>
                                                    <asp:Literal ID="DamageList"
                                                        runat="server" />
                                                </ul>
                                                <p>
                                                    <asp:linkbutton ID="Reset"
                                                        runat="server"
                                                        Text="Reset"
                                                        class="reset-damage btn btn-default"
                                                        Visible="false" />
                                                </p>
                                                <asp:image runat="server"
                                                    imageurl="https://bluesky.sirv.com/Global/Assets/Images/dynamic-forms/default.gif"
                                                    id="theImage" />
                                            </div>
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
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