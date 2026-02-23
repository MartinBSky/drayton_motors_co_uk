<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Mixed Search Page")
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
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.bsk = { pageType: "Used Vehicle Search" }
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <bsk-hypersearch>
                <span slot="header">
                    header
                    {{store.hs.searchQuery}} / {{store.hs.keywordText}}
                    <div class="d-flex flex-column gap-3 p-3">
                        <bsk-hypersearch-text-search>
                        </bsk-hypersearch-text-search>
                        <div class="d-flex flex-wrap align-items-center gap-2"
                            v-if="store.hs.tags.length > 0">
                            <span class="small">Your tags: </span>
                            <button type="button"
                                v-for="tag in store.hs.tags"
                                :key="tag"
                                :disabled="store.hs.staticQuery.includes(tag.value)"
                                class="badge bg-dark d-flex align-items-center gap-1"
                                @click="store.hs.removeFilterValue(tag.name, tag.value, tag.showAsPartialMatch)">
                                <span>{{tag.friendlyName || tag.name}} : </span><span>{{tag.friendlyValue || tag.value}}</span> <span class="fs-6"
                                    style="margin-top: -0.1rem;">&times;</span>
                            </button>
                        </div>
                    </div>
                </span>
                <span slot="filters">
                    filters
                </span>
                <span slot="list">
                    <bsk-hypersearch-view-toggle theme="iconToggle">
                    </bsk-hypersearch-view-toggle>
                    <bsk-hypersearch-repeater>
                    </bsk-hypersearch-repeater>
                </span>
                <span slot="pagination">
                    pagination / {{store.hs.pagination.totalPages}}
                    <!-- Standard pagination -->
                    <bsk-hypersearch-pagination theme="standard"
                        max-pages="7"></bsk-hypersearch-pagination>
                    <!-- Load more -->
                    <bsk-hypersearch-pagination theme="loadMore"
                        load-more-text="Show More Results"></bsk-hypersearch-pagination>
                </span>
            </bsk-hypersearch>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>