<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta haddingttp-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Website Ui</title>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="noindex,nofollow,noimageindex,noydir,noarchive,nosnippet">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">

    <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>

  <link href="/css/website-ui.css" rel="stylesheet" media="all">

</head>
<body class="page page_cms-page-folder" id="page-website-ui">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main dev" id="main">
      <section class="dev__section dev__colors dev-colors">
        <div class="dev-colors__swatches">
          <h2>Colors - Swatches</h2>
          <ul class="dev-colors__swatch-list">
            <li class="dev-colors__swatch dev-colors__swatch--primary">primary</li>
            <li class="dev-colors__swatch dev-colors__swatch--primary-alt">primary--alt</li>
            <li class="dev-colors__swatch dev-colors__swatch--secondary">secondary</li>
            <li class="dev-colors__swatch dev-colors__swatch--secondary-alt">secondary--alt</li>
          </ul>
        </div>

        <div class="dev-colors__variables">
          <h2>Colors - Backgound & Text</h2>
          <ul class="dev-colors__swatch-list">
            <li class="dev-colors__swatch dev-colors__swatch--background">background</li>
            <li class="dev-colors__swatch dev-colors__swatch--background-bars">background--bars</li>
            <li class="dev-colors__swatch dev-colors__swatch--background-inverted">background--inverted</li>
            <li class="dev-colors__swatch dev-colors__swatch--text">text</li>
            <li class="dev-colors__swatch dev-colors__swatch--text-inverted">text--inverted</li>
            <li class="dev-colors__swatch dev-colors__swatch--text-secondary">text--secondary</li>
            <li class="dev-colors__swatch dev-colors__swatch--link">link</li>
            <li class="dev-colors__swatch dev-colors__swatch--link-visited">link--visited</li>
            <li class="dev-colors__swatch dev-colors__swatch--link-hover">link--hover</li>
          </ul>
        </div>
      </section>

      <section class="dev__section dev__typography dev-type">
        <h2 class="dev-type__title">Typography</h2>
        <ul class="dev-type__fonts">
          <li class="dev-type__font dev-type-font dev-type-font--heading">
            <span class="dev-type-font__type">Heading</span>
            <hr class="dev-type-font__line">
            <div class="dev-type-font__family"></div>
            <div class="dev-type-font__weight"></div>
          </li>
          <li class="dev-type__font dev-type-font dev-type-font--body">
            <span class="dev-type-font__type">Body</span>
            <hr class="dev-type-font__line">
            <div class="dev-type-font__family"></div>
            <div class="dev-type-font__weight"></div>
          </li>
        </ul>

        <ul class="dev-type__tags">
          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">h1</span>
            <h1 class="dev-type-tag__preview">The spectacle before us was indeed sublime</h1>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-h1" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--heading"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-h1" class="dev-type-tag__margin-value dev-type-tag__margin-value--heading"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">h2</span>
            <h2 class="dev-type-tag__preview">The spectacle before us was indeed sublime</h2>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-h2" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--heading"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-h2" class="dev-type-tag__margin-value dev-type-tag__margin-value--heading"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">h3</span>
            <h3 class="dev-type-tag__preview">The spectacle before us was indeed sublime</h3>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-h3" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--heading"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-h3" class="dev-type-tag__margin-value dev-type-tag__margin-value--heading"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">h4</span>
            <h4 class="dev-type-tag__preview">The spectacle before us was indeed sublime</h4>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-h4" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--heading"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-h4" class="dev-type-tag__margin-value dev-type-tag__margin-value--heading"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">h5</span>
            <h5 class="dev-type-tag__preview">The spectacle before us was indeed sublime</h5>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-h5" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--heading"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-h5" class="dev-type-tag__margin-value dev-type-tag__margin-value--heading"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">h6</span>
            <h6 class="dev-type-tag__preview">The spectacle before us was indeed sublime</h6>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-h6" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--heading"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-h6" class="dev-type-tag__margin-value dev-type-tag__margin-value--heading"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">p</span>
            <p class="dev-type-tag__preview">The spectacle before us was indeed sublime</p>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-p" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height:  
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--p"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin:  
                <span id="dev-type-tag__m-p" class="dev-type-tag__margin-value dev-type-tag__margin-value--p"></span>
              </p>
            </div>
          </li>

          <li class="dev-type__tag dev-type-tag">
            <span class="dev-type-tag__name">small</span>
            <small class="dev-type-tag__preview">The spectacle before us was indeed sublime</small>
            <div class="dev-type-tag__values">
              <p class="dev-type-tag__font-size">
                Font-size: base * 
                <span id="dev-type-tag__fz-small" class="dev-type-tag__font-size-value"></span>
              </p>
              <p class="dev-type-tag__line-height">
                Line height: 
                <span class="dev-type-tag__line-height-value dev-type-tag__line-height-value--small"></span>
              </p>
              <p class="dev-type-tag__margin">
                Margin: 
                <span id="dev-type-tag__m-small" class="dev-type-tag__margin-value dev-type-tag__margin-value--small"></span>
              </p>
            </div>
          </li>
        </ul>
      </section>

      <section class="dev__section dev__buttons dev-buttons">
        <h2>Buttons & Links</h2>
        <p>Buttons used are in the master assets</p>
        <button class="btn btn--primary">Primary</button>
        <button class="btn btn--secondary">Secondary</button>
        <button class="btn btn--primary btn--outline">Primary</button>
        <button class="btn btn--secondary btn--outline">Secondary</button>
        
        <!-- Add Extra Buttons here -->
      </section>

      <section class="dev__section dev__spacing">
        <h2>Spacing</h2>

        <table class="dev-spacing-grid dev-spacing__grid">
          <thead>
            <th class="dev-spacing-grid__header">Type</th>
            <th class="dev-spacing-grid__header">Axis</th>
            <th class="dev-spacing-grid__header">Size</th>
            <th class="dev-spacing-grid__header">value</th>
          </thead>
          <tbody class="dev-spacing-grid__body">
            <tr>
              <td class="dev-spacing-grid__data">margin</td>
              <td class="dev-spacing-grid__data">x</td>
              <td class="dev-spacing-grid__data">sm</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--margin-x-sm"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">margin</td>
              <td class="dev-spacing-grid__data">x</td>
              <td class="dev-spacing-grid__data">xl</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--margin-x-xl"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">margin</td>
              <td class="dev-spacing-grid__data">y</td>
              <td class="dev-spacing-grid__data">sm</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--margin-y-sm"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">margin</td>
              <td class="dev-spacing-grid__data">y</td>
              <td class="dev-spacing-grid__data">xl</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--margin-y-xl"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">padding</td>
              <td class="dev-spacing-grid__data">x</td>
              <td class="dev-spacing-grid__data">sm</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--padding-x-sm"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">padding</td>
              <td class="dev-spacing-grid__data">x</td>
              <td class="dev-spacing-grid__data">xl</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--padding-x-xl"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">padding</td>
              <td class="dev-spacing-grid__data">y</td>
              <td class="dev-spacing-grid__data">sm</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--padding-y-sm"></td>
            </tr>
            <tr>
              <td class="dev-spacing-grid__data">padding</td>
              <td class="dev-spacing-grid__data">y</td>
              <td class="dev-spacing-grid__data">xl</td>
              <td class="dev-spacing-grid__data" id="dev-spacing-value--padding-y-xl"></td>
            </tr>
          </tbody>
        </table>
      </section>

      <section class="dev__section dev__icons">
      </section>

      <section class="dev__section dev__components dev-components">
        <h2>Components</h2>
        <div class="dev-components__component">
          <h3>Car Repeat</h3>
          <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1" runat="server" DataType="UsedCarData" CarsPerPage="1" Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
        </div>
      </section>
    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
