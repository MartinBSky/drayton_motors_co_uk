<%@ Page Language="vb" AutoEventWireup="false" CodeFile="valuation3.aspx.vb" Inherits="valuation3" %>
<script runat="server">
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
  <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive" />
  <meta name="robots" content="index,follow,noodp,noydir" />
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
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <COG:ParasolPage ID="ParasolPage" runat="server" DynamicLoad="True" PageType="Custom"  />
    <asp:Literal ID="CarDetails" runat="server" visible="false"/>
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

    <main class="main" id="main">

      <bsk-progress-bar max-step="4" step="3"></bsk-progress-bar>

      <bsk-form-layout>

        <div slot="heading">
          <h1><%= _cogCmsPageFolder.Title %></h1>   
          <div class="booking-summary my-5">
            <h4><%=CarDetails.Text.Substring(0, CarDetails.Text.IndexOf(","))%></h4>
            <p><%=CarDetails.Text.Substring(CarDetails.Text.IndexOf(",") + 1)%></p>
          
            <p>You're nearly finished. All we need now is a few more details including your contact information, which we will use to let you know our valuation of your car. When you have filled out the form, please click the get valuation button and we'll contact you within 24 hours (one working day).</p>
          </div>
        </div>
        
        <div slot="form">

          <form class="form-horizontal">
            <fieldset class="valuation">

              <h2 class="h4 text-center text-md-start">Your contact details</h2>

              <div class="d-flex flex-column gap-3">
                <div>
                  <label for="Dealership" class="multi-step-valuation-form-label form-label">Your preferred dealership <span class="required">*</span></label>
                  <asp:DropDownList ID="Dealership" runat="server" required="true" CssClass="form-select" ></asp:DropDownList>
                  <asp:RequiredFieldValidator ControlToValidate="Dealership" ID="RequiredFieldValidator0" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please choose an option for the above
                    </div>
                  </asp:RequiredFieldValidator>
                </div>

                <div>
                  <label for="Title" class="multi-step-valuation-form-label form-label">Title <span class="required">*</span></label>
                  <asp:DropDownList ID="Title" runat="server" required="true" CssClass="form-select">
                    <asp:ListItem Value="">Please select</asp:ListItem>
                    <asp:ListItem>Mr</asp:ListItem>
                    <asp:ListItem>Mrs</asp:ListItem>
                    <asp:ListItem>Miss</asp:ListItem>
                    <asp:ListItem>Dr</asp:ListItem>
                  </asp:DropDownList>
                  <asp:RequiredFieldValidator ControlToValidate="Title" ID="RequiredFieldValidator1" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please choose an option for the above
                    </div>
                  </asp:RequiredFieldValidator>

                </div>

                <div>
                  <label for="FirstName" class="multi-step-valuation-form-label form-label">First name <span class="required">*</span></label>
                  <asp:TextBox ID="FirstName" runat="server" required="true" CssClass="form-control " />
                  <asp:RequiredFieldValidator ControlToValidate="FirstName" ID="RequiredFieldValidator2" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please choose an option for the above
                    </div>
                  </asp:RequiredFieldValidator>
                </div>

                <div>
                  <label for="LastName" class="multi-step-valuation-form-label form-label">Last name <span class="required">*</span></label>
                  <asp:TextBox ID="LastName" runat="server" required="true" CssClass="form-control " />
                  <asp:RequiredFieldValidator ControlToValidate="LastName" ID="RequiredFieldValidator5" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please choose an option for the above
                    </div>
                  </asp:RequiredFieldValidator>
                </div>

                <div>
                  <label for="EmailAddress" class="multi-step-valuation-form-label form-label">Email address <span class="required">*</span></label>
                  <asp:TextBox ID="EmailAddress" runat="server" required="true" CssClass="form-control " />
                  <asp:RequiredFieldValidator ControlToValidate="EmailAddress" ID="RequiredFieldValidator3" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please enter a valid email address
                    </div>
                  </asp:RequiredFieldValidator>
                </div>

                <div>
                  <label for="Daytime" class="multi-step-valuation-form-label form-label">Telephone number <span class="required">*</span></label>
                  <asp:TextBox ID="Daytime" runat="server" required="true" CssClass="form-control " />
                  <asp:RequiredFieldValidator ControlToValidate="Daytime" ID="RequiredFieldValidator4" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please enter a daytime telephone number
                    </div>
                  </asp:RequiredFieldValidator>
                </div>

                <div>
                  <label for="Evening" class="multi-step-valuation-form-label form-label">Mobile number</label>
                  <asp:TextBox ID="Evening" runat="server" CssClass="form-control"/>
                </div>

                <div>
                  <label for="Postcode" class="multi-step-valuation-form-label form-label">Postcode <span class="required">*</span></label>
                  <asp:TextBox ID="Postcode" runat="server" required="true" CssClass="form-control " />
                  <asp:RequiredFieldValidator ControlToValidate="Postcode" ID="RequiredFieldValidator6" runat="server" ErrorMessage="Required" Display="Dynamic" ValidationGroup="a">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please enter your postcode
                    </div>
                  </asp:RequiredFieldValidator>
                </div>

                <div>
                  <p>Please select all the methods that you would like to be contacted by:</p>
                  <div class="d-flex flex-wrap gap-3">
                    <div class="form-check">
                      <input class="form-check-input" type="checkbox" ID="chkPost" runat="server">
                      <label for="chkPost" class="form-check-label">Letter</label>
                    </div>
                    <div class="form-check">
                      <input class="form-check-input" type="checkbox" ID="chkText" runat="server">
                      <label for="chkText" class="form-check-label">SMS</label>
                    </div>
                    <div class="form-check">
                      <input class="form-check-input" type="checkbox" ID="chkPhone" runat="server">
                      <label for="chkPhone" class="form-check-label">Phone</label>
                    </div>
                    <div class="form-check">
                      <input class="form-check-input" type="checkbox" ID="chkEmail" runat="server">
                      <label for="chkEmail" class="form-check-label">Email</label>
                    </div>
                  </div>
                </div>
              </div>

              <div class="d-flex justify-content-between mt-4 gap-3">
                <asp:LinkButton
                  ID="DaPrev"
                  class="btn"
                  runat="server"
                >
                <i class="fa-light fa-arrow-left-long-to-line"></i> Back
                </asp:LinkButton>
                <asp:Button
                  ID="DaNext"
                  runat="server"
                  Text="Continue"
                  class="btn btn-primary"
                  ValidationGroup="a"
                />
              </div>

            </fieldset>
          </form>

        </div>

      </bsk-form-layout>

      <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/foot/foot.aspx" -->
</body>
</html>

