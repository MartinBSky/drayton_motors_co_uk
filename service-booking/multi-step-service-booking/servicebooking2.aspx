<%@ Page Language="vb" AutoEventWireup="false" CodeFile="servicebooking2.aspx.vb" Inherits="ServiceBooking2" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="cc1" %>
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
      'pageType': 'Service Booking - Step 2'
    });

    window.bsk = {pageType: 'Service Booking - Step 2'}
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
                <label>Your reg number:
                <asp:Label ID="lblRegNo" runat="server"></asp:Label></label>

                <label>Your car:
                <asp:Label ID="lblCar" runat="server"></asp:Label></label>

                <label>Your car's mileage:
                <asp:Label ID="lblMileage" runat="server"></asp:Label></label>
              </fieldset>

              <fieldset>
                <legend>Your service and price</legend>
                <div runat="server" id="divCalculatedService" Visible="true">
                  <asp:CheckBox ID="chkCalculatedService" runat="server" />
                  <asp:Label ID="lblCalculatedService" runat="server"></asp:Label>
                </div>

                <div runat="server" id="divStandardService" Visible="false">
                  <asp:RadioButtonList ID="rblStandardService" runat="server" AutoPostBack="true" RepeatLayout="Flow">
                    <asp:ListItem ID="lstSummerSafetyCheck"  runat="server" Text="Summer Safety Check - &pound;35" Value="&pound;35"></asp:ListItem>
                    <asp:ListItem ID="lstBasicService" runat="server" Text="Basic Service - &pound;115" Value="&pound;115"></asp:ListItem>
                    <asp:ListItem ID="lstInterimService" runat="server" Text="Interim Service - &pound;149" Value="&pound;149"></asp:ListItem>
                    <asp:ListItem ID="lstFullService"  runat="server" Text="Full Service - &pound;199" Value="&pound;199"></asp:ListItem>
                    <asp:ListItem  runat="server" Text="None" Selected="True" Value="0"></asp:ListItem>
                  </asp:RadioButtonList>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkAddMOT" runat="server" Enabled="False" AutoPostBack="true" />  Add an MOT - <asp:Label ID="lblAddMOTPrice" runat="server">&pound;29</asp:Label> when booked with a service</label>
                  </div>
                </div>
              </fieldset>

              <fieldset>
                <legend>Additional services</legend>
                <p>Tick the boxes to select any additional services you require</p>

                <div id="service-extras">
                  <div id="divBrakeOptions" runat="server" visible="false">
                    <div class="checkbox">
                      <label><asp:CheckBox ID="chkBrakePads" runat="server" Text="&pound;0" /> Brake pads, front or rear</label>
                    </div>

                    <div class="checkbox">
                      <label><asp:CheckBox ID="chkBrakePadsDiscs" runat="server" Text="&pound;0" /> Brake disc and pads, front or rear</label>
                    </div>

                    <div class="checkbox">
                      <label><asp:CheckBox ID="chkCamBelt" runat="server" Text="&pound;0" /> Cam belt</label>
                    </div>

                    <div class="checkbox">
                      <label><asp:CheckBox ID="chkShockAbsorb" runat="server" Text="&pound;0" /> Shock absorbers, front</label>
                    </div>

                    <div class="checkbox">
                      <label><asp:CheckBox ID="chkClutch" runat="server" Text="&pound;0" /> Clutch</label>
                    </div>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkMOT" runat="server" Text="&pound;40" /> MOT only when booked online</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkMiniValet" runat="server" Text="&pound;9.99" /> Mini Valet</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkCleanAndValet" runat="server" Text="&pound;39" /> Clean and Valet</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkFullCleanAndValet" runat="server" Text="&pound;69" /> Full clean and Valet</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkHealthCheck" runat="server" Text="&pound;0" /> Free Vehicle Health Check when booked online</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkAirConditionngPurge" runat="server" Text="&pound;29" /> Air Conditioning Purge</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkAirConditionngReGas" runat="server" Text="&pound;59" /> Air Conditioning Re-Gas</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkAirConditioningFullService" runat="server" Text="&pound;79" /> Air Conditioning Full Service</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkDieselParticulateFilterService" runat="server" Text="&pound;250" /> Diesel Particulate Filter Service</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkDiagnostics" runat="server" Text="&pound;50" /> Diagnostics</label>
                  </div>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkCollection" runat="server" Text="Yes please" Autopostback="true" /> Free collection and delivery required*</label>
                  </div>

                  <p><small>*Collection times between 8am and 12pm Monday &ndash; Friday within a 5 mile radius of our location.</small></p>

                  <div class="checkbox">
                    <label><asp:CheckBox ID="chkCourtesyCar" runat="server" Text="Yes please" Autopostback="true" /> Courtesy car**</label>
                  </div>

                  <p><small>**Courtesy car requires at least 7 days notice prior to booking date.</small></p>

                  <div class="mb-3 clearfix">
                    <label>Any other comments</label>
                    <asp:TextBox ID="txtComments" runat="server" Rows="5" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
                  </div>

                  <div class="mb-3 clearfix">
                    <label>Choose location</label>
                    <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-control">
                      <asp:ListItem Value="0">Please select</asp:ListItem>
                    </asp:DropDownList>
                    <asp:comparevalidator id="cvLocation" runat="server" ControlToValidate="ddlLocation" ErrorMessage="* Please select your preferred location" Operator="NotEqual" ValueToCompare="0">
                      <div class="alert alert-danger" role="alert">
                        <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                        <span class="visually-hidden">Error:</span>
                        Please select your preferred location
                      </div>
                    </asp:comparevalidator>
                  </div>
                </div>
              </fieldset>

              <fieldset>
                <legend>When would you like your service?</legend>

                <div class="mb-3 clearfix">
                  <label>Choose date*</label>
                  <asp:TextBox ID="txtDate" runat="server" CssClass="form-control"></asp:TextBox>
                  <asp:requiredfieldvalidator id="rfvDate" runat="server" ErrorMessage="* Please choose a date for your service" Display="Dynamic" ControlToValidate="txtDate">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please choose a date for your service
                    </div>
                  </asp:requiredfieldvalidator>
                  <asp:RegularExpressionValidator id="revDate" runat="server" ErrorMessage="* Please enter the service date in the format DD/MM/YYYY" Display="Dynamic" ControlToValidate="txtDate" ValidationExpression="(0[1-9]|[12][0-9]|3[01])[- /.](0[1-9]|1[012])[- /.](19|20)\d\d">
                    <div class="alert alert-danger" role="alert">
                      <span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
                      <span class="visually-hidden">Error:</span>
                      Please enter the service date in the format DD/MM/YYYY
                    </div>
                  </asp:RegularExpressionValidator>
                </div>

                <p><small>*Mon-Sat excluding free collection and delivery service<br> *Free collection and delivery service available Mon-Fri and requires at least 4 days notice<br> *Courtesy car requires at least 7 days notice prior to booking date</small></p>

                <div class="mb-3 clearfix">
                  <asp:Button ID="btnContinue" runat="server" Text="Continue to Step 3" CssClass="btn btn-primary" />
                  <asp:Label ID="lblInvalid" runat="server" ForeColor="Red"></asp:Label>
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
  <script>
  $(function () {
    $("#txtDate").datepicker({
      minDate: '+2d',
      maxDate: '+1Y +0M +0D',
      dateFormat: 'dd/mm/yy',
      beforeShowDay: noHolidays,
      firstDay: 1
    });
  });

  HolidayDates = [
    [12, 26], [12, 27]
  ];

  function noHolidays(date) {
    for (i = 0; i < HolidayDates.length; i++) {
      if (date.getMonth() == HolidayDates[i][0] - 1		//If holiday day
        && date.getDate() == HolidayDates[i][1]) {
      return [false, ''];
      }
      if (date.getDay() == 0) {		//If sunday
      return [false, ''];
      }
    }
    return [true, ''];
  }

  function noWeekendsOrHolidays(date) {
    var noWeekend = $.datepicker.noWeekends(date);
    if (noWeekend[0]) {
      return noHolidays(date);
    } else {
      return noWeekend;
    }
  }

  function GetMinDate(String) {
    today = new Date();
    day = today.getDay();

    if (day == 0){
      minDate = '+4d'
    }
    else if (day == 1){
      minDate = '+3d'
    }
    else if (day == 2){
      minDate = '+3d'
    }
    else if (day == 3){
      minDate = '+3d'
    }
    else if (day == 4){
      minDate = '+5d'
    }
    else if (day == 5){
      minDate = '+5d'
    }
    else if (day == 6){
      minDate = '+5d'
    }
    else {
      minDate = '+3d'
    }

    return minDate.toString();
  }

  </script>
</body>
</html>