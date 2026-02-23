<ol%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
  CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
  <script runat="server">
    ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Website UI")
    ReadOnly _cogCmsVaryingContainerWidthsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("varying-container-widths")
    ReadOnly _cogCmsWrappingWithContentAreaPanel As CogCmsPanelItem = CmsPanelService.GetPanel("wrapping-with-content-area")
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
    <meta haddingttp-equiv="X-UA-Compatible" content="IE=edge" />
    <title>Working with CMS Grid</title>
    <meta name="author" content="Bluesky Interactive">
    <meta name="robots" content="noindex,nofollow,noimageindex,noydir,noarchive,nosnippet">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
      <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
  </head>
  <body v-cloak class="page">
    <form id="form1" runat="server">
      <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
      <!--#include file="/inc/components/header.aspx" -->
      <main class="main dev" id="main">
        <bsk-page-hero-img title="Working with CMS Grid"
          body-text="A collection of tips for working with cms grid.">
        </bsk-page-hero-img>

        <bsk-cookbook-example title="always wrap a new component in a new content area">
          <span slot="copy">
            <p>When you create a new component, always wrap it in a new content area. This will allow you to control the layout of the component and its content.
              By default a consistent spacing is applied to all content areas. This will ensure that each component is visually separated from the others with a consistent margin.</p>
              <ol>
              <li>create a new content area and choose the column layout you need (1-col, 2-col, sidebar-left, etc)</li>
              <li>add your components to the content area</li>
              <li>when you are adding a new row, always start with a new content area</li>
              <li><strong>even if you are adding 2 components that share the same column layout, always wrap each of them in a new content area</strong></li>
              </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsWrappingWithContentAreaPanel.Grid) %>
          </span>
        </bsk-cookbook-example>

        <bsk-cookbook-example title="varying container widths">
          <span slot="copy">
            <p>On the template pages, you will see text content areas are in varied container widths. This is to create
              visual interest and to break up the page.
              You can do this on any pages you build from scratch by setting the container width in the settings of the content area.</p>
            <ul>
              <li>create a content area</li>
              <li>in settings :<ul>
                  <li>set the container width to small, medium, large, or full, as needed</li>
                </ul>
              </li>
            </ul>
            <p>This can be useful with a variety of components such as text content, full width images, and a 2-col
              image with text. Check the example below :</p>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsVaryingContainerWidthsPanel.Grid) %>
          </span>
        </bsk-cookbook-example>

    </main>
      <template bsk-element="bsk-cookbook-example">
        <style>
          bsk-cookbook-example {
            & [slot="copy"] p {
              max-width: 92ch;
            }
            & ::marker {
              color: var(--bs-primary);
            }
            /* summary {
              list-style: none;
              &::-webkit-details-marker {
              display: none;
              }
            } */

          }
        </style>
        <section class="container section-mt-1 section-mb-1">
          <details :id="title.replace(/\s/g, '-')">
            <summary class="h4 mb-3 text-capitalize">{{title}}</summary>
            <slot name="copy"></slot>
          </details>
          <!-- <h4>Example below: </h4> -->
        </section>
        <slot name="example"></slot>
        <span class="section-mb-3"></span>
      </template>
      <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
  </body>
  </html>