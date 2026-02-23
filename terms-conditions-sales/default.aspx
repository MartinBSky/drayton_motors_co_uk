<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
    CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

    <script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Autotransact Sales Terms")
    </script>

    <!DOCTYPE html>
    <!--[if lt IE 7]><html class="ie ie6 no-js" lang="en"><![endif]-->
    <!--[if IE 7]><html class="ie ie7 no-js" lang="en"><![endif]-->
    <!--[if IE 8]><html class="ie ie8 no-js" lang="en"><![endif]-->
    <!--[if IE 9]><html class="ie ie9 no-js" lang="en"><![endif]-->
    <!--[if (gte IE 10)|!(IE)]><!-->
    <html lang="en" class="no-js">
    <!--<![endif]-->

    <head runat="server">
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <title>
            <%=_cogCmsPageFolder.SeoInformation.MetaTitle %>
        </title>
        <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
            <meta name="author" content="Bluesky Interactive" />
            <meta name="robots" content="index,follow,noodp,noydir" />
            <meta charset="utf-8" />
            <asp:PlaceHolder runat="server">
                <COG:SEOCanonical runat="server" />
                <!--#include file="/inc/head/head.aspx" -->
            </asp:PlaceHolder>
            <script>
                window.dataLayer.push({
                    pageType: "Sales Terms",
                });

                window.bsk = { pageType: 'Sales Terms' }
            </script>
    </head>

    <body class="page">
        <form id="form1" runat="server">
            <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

            <!--#include file="/inc/components/header.aspx" -->

            <div class="container">
                <h1>
                    <%=_cogCmsPageFolder.Title %>
                </h1>
                <% If Not String.IsNullOrEmpty(_cogCmsPageFolder.Grid) Then
                    Response.Write(_cogCmsPageFolder.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
                    End If %>
            </div>
            </main>
            </div>

            <!--#include file="/inc/components/footer.aspx" -->
        </form>

        <!--#include file="/inc/js/js-foot.aspx" -->
    </body>

    </html>