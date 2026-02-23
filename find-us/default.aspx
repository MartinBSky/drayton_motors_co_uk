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
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
  <head runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>#pagetitle#</title>
    <meta name="description" content="#pagedescription#" />
    <meta name="author" content="Bluesky Interactive" />
    <meta name="robots" content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
    <asp:PlaceHolder runat="server">
      <COG:SEOCanonical runat="server" />
      <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
      window.dataLayer.push({
        pageType: "Find Us",
      });

      window.bsk = {pageType: 'Find Us'}
    </script>
  </head>
  <body class="page">
    <form id="form1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

      <!--#include file="/inc/components/header.aspx" -->

      <div class="container">
        <h1><%=_cogCmsPageFolder.Title %></h1>
        
        <% 
        If Not String.IsNullOrEmpty(_cogCmsPageFolder.Grid) Then
          Response.Write(_cogCmsPageFolder.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
        End If
        %>

        <aside class="card mb-4">
          <div class="card-body">
            <div class="row">
              <div class="col-12 col-md-6">
                <div class="mb-3">
                  <h4>
                    <label class="form-label" for="quick-search"
                      >Quick search</label
                    >
                  </h4>
                  <input
                    class="form-control"
                    type="text"
                    name="quick-search"
                    id="find-us-search__quick-search-input"
                    placeholder="Type to search"
                    class="input"
                  />
                </div>
              </div>

              <div class="col-12 col-md-6">
                <div class="mb-3">
                  <h4>
                    <label class="form-label" for="postcode">Postcode</label>
                  </h4>
                  <div class="input-group">
                    <input
                      type="text"
                      name="postcode"
                      class="form-control"
                      id="find-us-search__postcode-input"
                      placeholder="Postcode"
                    />
                    <button
                      class="btn btn-primary"
                      id="find-us-search__postcode-submit"
                    >
                      <i class="fa-regular fa-magnifying-glass"></i>
                    </button>
                  </div>
                </div>
              </div>

              <div class="col-12">
                <div class="mb-3">
                  <h4>
                    <label
                      class="form-label"
                      for="find-us-search__current-location"
                      >Use Current Location</label
                    >
                  </h4>
                  <div class="d-grid">
                    <button
                      class="btn btn-primary btn-block"
                      id="find-us-search__current-location"
                    >
                      <i class="fa-regular fa-location-dot"></i> Location Search
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </aside>
      </div>

      <div class="container">
        <main class="main mb-5" id="main">
          <COG:COGDealerRepeater_V2
            ID="FindUsRepeater"
            CssClass="row_dynamicrepeater"
            runat="server"
            Template="/COGTemplates/Dealer/FindUsRepeater.ascx"
          />
        </main>
      </div>

      <!--#include file="/inc/components/footer.aspx" -->
    </form>

    <!--#include file="/inc/js/js-foot.aspx" -->
  </body>
</html>
