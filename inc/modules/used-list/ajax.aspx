<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Used car results")
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en" class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
    <meta name="author" content="Bluesky Interactive">
    <meta name="robots" content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
    <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
    <COG:SEOCanonical runat="server" />
    <% Else %>
    <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>
    <!--#include file="/inc/head/head.aspx" -->
    <!--#include file="/inc/tracking/datalayer/datalayer-used-search.aspx" -->

    </asp:PlaceHolder>

  <script>
    window.bsk = {
      pageType: "Used Car Results"
    }
  </script>
</head>

<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <!-- Use this string to create an if statement for exceptions to the capitalize class in H1, i.e. BMW -->
    <% Dim strVehicle As String = Trim(Replace(Replace(Request("COGManufacturer") & " " & Replace(Request("COGModel"), "%", ""), ",", ", "), "-1", "")) %>

    <main class="main overflow-hidden bg-light" id="main">
      <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1" runat="server" DataType="UsedCarData" CarsPerPage="15" DynamicPagerID1="PagerBottom" DynamicPagerRangeID1="DynamicPagerRangeTop" Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
        Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>

  <!--#include file="/inc/js/js-foot.aspx" -->

</body>

</html>