<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Careers")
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
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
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
      'pageType': 'Careers'
    });

    window.bsk = {pageType: 'Careers'}
  </script>
</head>
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <main class="main" id="main">
      <bsk-page-hero-img title="<%=_cogCmsPageFolder.Title %>"
        img-src="<%=_cogCmsPageFolder.Image %>">
        </bsk-page-hero-img>
      <section class="py-5 py-xl-7">
        <div class="container">
          <div class="row" id="results-controls">
            <div class="col">
              <div class="controls">
                <div class="pagination">
                  <cog:cogdynamicpager_v2 id="PagerTop" runat="server" showfirstandlast="true" PageType="JobData" />
                </div>
              </div>
            </div><!-- Col End -->
          </div><!-- Row End -->
          <div class="row" id="job-list">
            <COG:COGDynamicRepeater_V1 ID="JobRepeater" runat="server" Template="/COGTemplates/Careers/JobRepeater.ascx" dynamicpagerid1="PagerTop" dynamicpagerid2="PagerBottom" itemsperpage="12" EmptyTemplate="/COGTemplates/Careers/JobRepeaterEmpty.ascx" DataType="JobData" />
          </div><!-- Row End -->
          <div class="row" id="results-controls">
            <div class="col">
              <div class="controls">
                <div class="pagination">
                  <cog:cogdynamicpager_v2 id="PagerBottom" runat="server" showfirstandlast="true" PageType="JobData" />
                </div>
              </div>
            </div><!-- Col End -->
          </div><!-- Row End -->
        </div>
      </section>          
        <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>

