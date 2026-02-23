<ol%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false"
  CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
  <script runat="server">
    ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Website UI")
    ReadOnly _cogCmsAnchorLinkGroupPanel As CogCmsPanelItem = CmsPanelService.GetPanel("anchor-link-group")
    ReadOnly _cogCms2ColImageWithTextPanel As CogCmsPanelItem = CmsPanelService.GetPanel("2-col-image-with-text")
    ReadOnly _cogCms3ColSpotlightTextPanel As CogCmsPanelItem = CmsPanelService.GetPanel("3-col-spotlight")
    ReadOnly _cogCms4ColIconSpotlightPanel As CogCmsPanelItem = CmsPanelService.GetPanel("4-col-icon-spotlight")
    ReadOnly _cogCmsMeetTheTeamCardsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("meet-the-team-cards-pattern")
    ReadOnly _cogCmsVaryingContainerWidthsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("varying-container-widths")
    ReadOnly _cogCmsSidebarSmallPanel As CogCmsPanelItem = CmsPanelService.GetPanel("sidebar-small-pattern")
    ReadOnly _cogCms2ColLargeSpotlightPanel As CogCmsPanelItem = CmsPanelService.GetPanel("2-col-large-spotlight")
    ReadOnly _cogCms2Col1ImageSliderAndTextPanel As CogCmsPanelItem = CmsPanelService.GetPanel("2-col-1-image-slider-and-text")
    ReadOnly _cogCmsAutoGridCardsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("auto-grid-cards")
    ReadOnly _cogCmsLogoCardsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("logo-cards")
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
    <title>Cookbook</title>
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
        <!-- <bsk-page-hero title="CMS Grid Cook Book">
        <span slot="body-copy-one">
          <p>A collection of recipes for CMS Grid content sections, with examples pulling from cms panels.</p>
        </span>
      </bsk-page-hero> -->
        <bsk-page-hero-img title="CMS Cookbook"
          body-text="A collection of recipes for CMS Grid content sections, with examples pulling from cms panels.">
        </bsk-page-hero-img>
        <bsk-cookbook-example title="2-col large spotlight pattern">
          <span slot="copy">
            <p>This will create a 2 column layout with a large image, and text content area with auto-styled spacing.
            </p>
            <ol>
              <li>create a 2 col content area</li>
              <li>in settings :<ol>
                  <li>set width to your preference eg foll or large</li>
                </ol>
              </li>
              <li>repeat the following for each of the two columns:<ol>
                  <li><strong>in the column settings</strong>
                    <ol>
                      <li>add a class of spotlight</li>
                    </ol>
                  </li>
                  <li>create a foll width image</li>
                  <li>create a title tag (eg h3)</li>
                  <li>create a rich text area for paragraph text</li>
                  <li>create a button component.</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCms2ColLargeSpotlightPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="2-col image with text pattern">
          <span slot="copy">
            <p>This will create a 2 column layout with an image, and text content area that with auto-styled spacing.
            </p>
            <ol>
              <li>create a 2 col section</li>
              <li>add a full width image to one of the 2 columns</li>
              <li>for the other column:
                <ol type="A">
                  <li>add a title tag (eg h3)</li>
                  <li>add a rich text area for paragraph text</li>
                  <li>add another rich text area for list items</li>
                  <li>add a button component.</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCms2ColImageWithTextPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="2-col 1-image slider and text pattern">
          <span slot="copy">
            <p>This will create a 2 column layout with a slider that shows 1 large image at all breakpoints, and a text
              content area with auto-styled spacing in the second column.</p>
            <ol>
              <li>create a 2 col content area</li>
              <li>in the first column create a gallery component<ol>
                  <li><strong>in the column settings</strong></li>
                  <li>add a class of gallery-1-slide</li>
                </ol>
              </li>
              <li>add the images you want to show to the gallery</li>
              <li>in the second column:<ol>
                  <li>add a title tag (eg h3)</li>
                  <li>add a rich text area for paragraph text</li>
                  <li>add a button component</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCms2Col1ImageSliderAndTextPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="3 col spotlight pattern">
          <span slot="copy">
            <p>This will create 3 spotlight panels each with an image, title, and text content area and cta</p>
            <ol>
              <li>create a 3 col content area</li>
              <li>repeat the following for each column:<ol>
                  <li>add a foll width image</li>
                  <li>add a title tag (eg h3)</li>
                  <li>add a rich text area for paragraph text</li>
                  <li>add a button component.</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCms3ColSpotlightTextPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="4 col icon spotlight pattern">
          <span slot="copy">
            <p>This will create 4 spotlight panels each with an icon, title, and text content area and cta.
              The icon images will be fixed width, rather than responsive width.
              This means the icon image will not become oversized on larger screens.</p>
            <ol>
              <li>create a 4 col content area</li>
              <li>in settings add a class of icons and set text alignment to centre</li>
              <li>repeat the following for each column:<ol>
                  <li>add a &#39;Foll Image&#39; an add your icon (eg as png) to the image field</li>
                  <li>add a title tag (eg h3)</li>
                  <li>add a rich text area for paragraph text</li>
                  <li>add a button component.</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCms4ColIconSpotlightPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="auto-grid cards pattern">
          <span slot="copy">
            <p>If you are not sure if you may need to change the number of cards in the future, you can use the
              auto-grid cards pattern.
              This will create a grid of cards that will automatically change the grid layout based on the number of
              cards.</p>
            <ol>
              <li>create a 1 col content area</li>
              <li>create a cards component</li>
              <li>add as many cards as you need. <strong>Add an even number of cards to keep the grid layout
                  consistent.</strong></li>
              <li>for each card:<ol>
                  <li>add an image</li>
                  <li>add a title</li>
                  <li>add a text area for paragraph text</li>
                  <li>add link text</li>
                  <li>add a link url
                    <strong>Each card button will automatically be given button primary styling. This is not changeable
                      in cms as it is with the 2-col,3-col, or 4-col spotlight pattern</strong></li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsAutoGridCardsPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="meet the team cards pattern">
          <span slot="copy">
            <p>This will create a grid of cards with rounded images that are designed to display team member
              information. The grid will automatically update the col structure based on the number of cards.</p>
            <ol>
              <li>create a 1 col content area</li>
              <li>in content area settings :<ol>
                  <li>add classes of mb-0 section-pt-2 section-pb-1</li>
                  <li>set bg colour to light</li>
                  <li>set text alignment to centre</li>
                </ol>
              </li>
              <li>add a title tag (eg h2)</li>
              <li>directly below add another 1 col content area</li>
              <li>in settings :<ol>
                  <li>add classes of rounded-images mt-0</li>
                  <li>set bg colour to light</li>
                  <li>set text alignment to centre</li>
                </ol>
              </li>
              <li>Add a 'Cards' component</li>
              <li>Add a card for each team member with :<ol>
                  <li>an image</li>
                  <li>their name in the title field</li>
                  <li>their job description in the text field</li>
                  <li><strong>do not</strong> use the link text or link url fields</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsMeetTheTeamCardsPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="varying container widths">
          <span slot="copy">
            <p>On the template pages, you will see text content areas are in varied container widths. This is to create
              visual interest and to break up the page.
              You can do this by setting the container width in the settings of the content area.</p>
            <ul>
              <li>create a 1 col content area</li>
              <li>in settings :<ul>
                  <li>set the container width to small, medium, large, or full, as needed</li>
                </ul>
              </li>
            </ul>
            <p>This can be useful with a variety of components such as text content, full width images, and a 2-col
              image with text</p>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsVaryingContainerWidthsPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="sidebar small pattern">
          <span slot="copy">
            <p>By default a sidebar left or sidebar right will take up 1/3 of the row width with an image, and 2/3 with
              text content.
              You can also create a variation of a sidebar left with a 1/6 and 5/6 split instead.
              This can be useful if you have a small or fixed size image to show, such as an icon.
              Using multiple of these sections can create a nice visual pattern on the page.</p>
            <ul>
              <li>create a 'Sidebar Left' content area</li>
              <li>in settings :<ul>
                  <li>add classes of sidebar-small icons</li>
                  <li>set width to full</li>
                </ul>
              </li>
              <li>add your icon (eg as png with transparent background) to the image field</li>
              <li>add a title (eg h3) to the second column</li>
              <li>add a rich text area for your paragraph text in the second column</li>
              <li>repeat from the start for each section, creating a new 1 col content area each time</li>
            </ul>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsSidebarSmallPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <bsk-cookbook-example title="logo cards pattern">
          <span slot="copy">
            <p>This will create a grid of cards specifically for logo images, such as manufacturer logos.
              The grid will automatically update the col structure based on the number of cards.
              It is flexible and can be used for any number between 2 to 8 logo cards.</p>
            <ol>
              <li>create a 1 col content area</li>
              <li>in the content area settings :<ol>
                  <li>add class of logo-cards</li>
                  <li>set width to foll</li>
                </ol>
              </li>
              <li>add a Cards component</li>
              <li>Add a card for each logo with :<ol>
                  <li>an image</li>
                  <li>a link url if required</li>
                  <li>their name in the title field</li>
                  <li>their job description in the text field</li>
                  <li><strong>do not</strong> use the title, text or link text fields</li>
                </ol>
              </li>
            </ol>
          </span>
          <span slot="example">
            <% modifyAndRenderGrid(_cogCmsLogoCardsPanel.Grid) %>
          </span>
        </bsk-cookbook-example>
        <!-- <bsk-cookbook-example title="sticky anchor link group pattern">
        <span slot="copy">
          <p>This will create a full width anchor link group that will changed to a fixed position on scroll.</p>
          <ol>
            <li>Create a 1 col content area</li>
            <li>click settings and :
              <ol type="A">
                <li>add a class of anchor-link-group</li>
                <li>set to bg-light</li>
                <li>set width to full</li>
              </ol>
            </li>
            <li>create a &#39;Link Group&#39; component</li>
            <li>and add text / link pairs to the &#39;Link Group&#39; as needed</li>
          </ol>
        </span>
        <span slot="example">
          <% modifyAndRenderGrid(_cogCmsAnchorLinkGroupPanel.Grid) %>
        </span>
      </bsk-cookbook-example> -->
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