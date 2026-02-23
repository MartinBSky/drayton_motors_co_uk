<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
  CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Find Us")
  </script>
<!DOCTYPE html>
<!--[if lt IE 7]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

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
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
      window.dataLayer.push({
        pageType: "Find Us",
      });
      window.bsk = { pageType: "Find Us" }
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
        <main class="main">
            <bsk-page-hero-img title="<%=_cogCmsPageFolder.Title %>"
                img-src="<%=_cogCmsPageFolder.Image %>">
            </bsk-page-hero-img>
            <section class="py-5 py-xl-7">
                <div class="container">
                    <div class="row">
                        <!-- <h1 class="text-center">
                <%=_cogCmsPageFolder.Title%>
              </h1> -->
                        <div class="col-md-6">
                            <div class="mb-3">
                                <div class="input-group">
                                    <input type="text"
                                        name="postcode"
                                        class="form-control"
                                        id="find-us-search__postcode-input"
                                        placeholder="Search with your Postcode" />
                                    <button class="btn btn-primary"
                                        id="find-us-search__postcode-submit">
                                        Search
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <div class="d-grid">
                                    <button class="btn btn-primary btn-block"
                                        id="find-us-search__current-location">
                                        <i class="icon icon-location mr-2"></i> Location Search
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="container">
                    <%=_cogCmsPageFolder.Grid %>
                </div>
                <div class="container">
                    <bsk-remove-repeater-div class="row row-cols-1 row-cols-md-2 row-cols-lg-4">
                        <COG:COGDealerRepeater_V2 ID="FindUsRepeater"
                            runat="server"
                            Template="/COGTemplates/Dealer/FindUsRepeater.ascx" />
                    </bsk-remove-repeater-div>
                </div>
            </section>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>