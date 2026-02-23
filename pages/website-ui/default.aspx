<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Website UI")
  ReadOnly _cogCmsBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByTag("")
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
  <meta name="robots" content="noindex,nofollow,noimageindex,noydir,noarchive,nosnippet">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">

    <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
      <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>
    <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageTitle': 'Page - <%=_cogCmsPageFolder.Title %>' 
    });
  </script>

  <link href="/css/website-ui.css" rel="stylesheet" media="all">

</head>
<body class="page page_cms-page-folder">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main" id="main">

      <!-- start: page content -->
      <section class="section">

        <div class="container">
          <div class="row">
            <div class="col-12">
              <h1><%=_cogCmsPageFolder.Title %></h1>
              <%=_cogCmsPageFolder.Grid %>
            </div>
          </div>
        </div>

      </section>
      <!-- end: page content -->

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="logos">
        <div class="container">
          <div class="row">
          <div class="col-12">
            <img src="/img/header/logo.png" alt="Website logo" width="" height="">
          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="typography">
        <div class="container">
          <div class="row">

            <div class="col-12 col-lg-5">
              <h1>Heading 1</h1>
              <h2>Heading 2</h2>
              <h3>Heading 3</h3>
              <h4>Heading 4</h4>
              <h5>Heading 5</h5>
              <h6>Heading 6</h6>
            </div>

            <div class="col-12 col-lg-7">
              <p class="lead">Lead paragraph text curabitur dapibus commodo arcu, quis mollis erat condimentum vel. Nunc ac iaculis justo. Proin orci ante, sollicitudin at libero in, posuere sodales felis. Aliquam dictum mollis ultricies. Sed commodo <a href="#">example link in text</a> magna at aliquet convallis. Sed cursus urna non suscipit rhoncus. Suspendisse potenti. Vestibulum a tincidunt nisl. Quisque viverra ultrices pellentesque. Aliquam erat volutpat. Vivamus pulvinar leo leo, at blandit lorem efficitur sit amet. Sed vestibulum leo ut justo suscipit hendrerit. Nam tincidunt turpis tellus, sit amet accumsan justo luctus eu.</p>

              <p>Example paragraph text to display font-size, letter-spacing, line-height, paragraph spacing etc. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed tristique convallis justo. Suspendisse pellentesque mi eu velit blandit, <a href="#">example link in text</a> eget lobortis eros porttitor. Curabitur arcu felis, aliquet lobortis nulla vitae, fringilla hendrerit nibh. Duis diam risus, tincidunt at nibh nec, lacinia molestie arcu. Proin id consectetur risus. Sed ligula quam, vulputate eu erat vitae, venenatis laoreet augue. Cras ac hendrerit sem, vitae bibendum elit. Vivamus quis interdum quam. Donec fermentum laoreet neque quis luctus. Mauris at mollis sem.</p>
              
              <p>Suspendisse efficitur sapien lorem, nec consectetur tellus ornare in. Aenean accumsan erat facilisis, sagittis nisl id, blandit felis. Quisque luctus ut metus nec venenatis. Curabitur nec vulputate dolor. Mauris venenatis augue nulla. Aliquam at risus ex. Praesent dignissim, odio sit amet feugiat vulputate, sapien dolor tempus enim, eget condimentum justo sapien eget ligula. Phasellus vulputate, velit vel ultrices placerat, felis massa ornare nunc, at luctus sem magna non elit. Aenean suscipit eros mauris, vitae placerat ex consequat at. Cras odio nisi, luctus eu pharetra eget, ultrices sit amet leo. Vivamus turpis felis, congue quis suscipit sed, eleifend at nunc.</p>
            </div>
          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="buttons">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <h2>Buttons</h2>
            </div>
            <div class="col-12">
              <a href="#" class="btn btn--primary">Primary button</a>
              <a href="#" class="btn btn-outline-primary">Primary button bordered</a>
              <a href="#" class="btn btn-secondary">Secondary button</a>
              <a href="#" class="btn btn-outline-secondary">Secondary button bordered</a>
              <a href="#" class="btn btn-link">Link button</a>
            </div>
          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="tables">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <h2>Tables</h2>
              <table class="table">
                <thead>
                  <tr>
                    <th scope="col">#</th>
                    <th scope="col">First</th>
                    <th scope="col">Last</th>
                    <th scope="col">Handle</th>
                  </tr>
                </thead>
                <tbody>
                  <tr>
                    <th scope="row">1</th>
                    <td>Tom</td>
                    <td>Barber</td>
                    <td>@Tom-Barber</td>
                  </tr>
                  <tr>
                    <th scope="row">2</th>
                    <td>Radu</td>
                    <td>Banu</td>
                    <td>@rad-ban</td>
                  </tr>
                  <tr>
                    <th scope="row">3</th>
                    <td>Martin</td>
                    <td>Saunders</td>
                    <td>@MartinBSky</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="display-headings">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <p class="display-1">Display heading 1</p>
              <p class="display-2">Display heading 2</p>
              <p class="display-3">Display heading 3</p>
            </div>
          </div>
        </div>
      </section>

      <section class="section bg-primary" id="backgrounds-primary">
        <div class="container">
          <div class="row">
            <div class="col-12 col-md-7">
              <h2>Text on primary background</h2>
              <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla egestas accumsan purus, eget venenatis leo scelerisque in. Nullam ut dui est. Cras lacinia ac elit ut elementum.</p>
              <p>Ut et risus sed tellus convallis fringilla ac in enim. In odio ipsum, blandit sit amet viverra vitae, feugiat non risus. Maecenas feugiat eleifend dui, sit amet accumsan lorem.</p>
              <a href="#" class="btn btn--primary">Find out more</a>
            </div>
          </div>
        </div>
      </section>

      <section class="section" id="banners">
        <div class="container">
          <% If _cogCmsBanners.Any() Then %>
          <!-- START: slider -->
          <div class="slider">
          
            <% For Each banner In _cogCmsBanners.Take(3) %>
              <div class="slider-item slider__slider-item">
                <!--#include file="/COGTemplates/COGCMS/Banner.aspx" -->
              </div>
            <% Next %>
            
          </div>
          <!-- END: slider -->
          <% End If %>
        </div>
      </section>

      <section class="section bg-secondary" id="backgrounds-secondary">
        <div class="container">
          <div class="row">
            <div class="col-12 col-md-7">
              <h2>Text on secondary background</h2>
              <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla egestas accumsan purus, eget venenatis leo scelerisque in. Nullam ut dui est. Cras lacinia ac elit ut elementum.</p>
              <p>Ut et risus sed tellus convallis fringilla ac in enim. In odio ipsum, blandit sit amet viverra vitae, feugiat non risus. Maecenas feugiat eleifend dui, sit amet accumsan lorem.</p>
              <a href="#" class="btn btn--primary">Find out more</a>
            </div>
          </div>
        </div>
      </section>

      <section class="section" id="">
        <div class="container">
          <div class="row">
            <div class="col-12">

              <!-- start: accordion -->
              <div class="accordion" id="accordionExample">
                <div class="card">
                  <div class="card-header" id="headingOne">
                    <h5 class="mb-0">
                      <button class="btn btn-link" type="button" data-toggle="collapse" data-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                        Collapsible Group Item #1
                      </button>
                    </h5>
                  </div>

                  <div id="collapseOne" class="collapse show" aria-labelledby="headingOne" data-parent="#accordionExample">
                    <div class="card-body">
                      Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
                    </div>
                  </div>
                </div>
                <div class="card">
                  <div class="card-header" id="headingTwo">
                    <h5 class="mb-0">
                      <button class="btn btn-link collapsed" type="button" data-toggle="collapse" data-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                        Collapsible Group Item #2
                      </button>
                    </h5>
                  </div>
                  <div id="collapseTwo" class="collapse" aria-labelledby="headingTwo" data-parent="#accordionExample">
                    <div class="card-body">
                      Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
                    </div>
                  </div>
                </div>
                <div class="card">
                  <div class="card-header" id="headingThree">
                    <h5 class="mb-0">
                      <button class="btn btn-link collapsed" type="button" data-toggle="collapse" data-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                        Collapsible Group Item #3
                      </button>
                    </h5>
                  </div>
                  <div id="collapseThree" class="collapse" aria-labelledby="headingThree" data-parent="#accordionExample">
                    <div class="card-body">
                      Anim pariatur cliche reprehenderit, enim eiusmod high life accusamus terry richardson ad squid. 3 wolf moon officia aute, non cupidatat skateboard dolor brunch. Food truck quinoa nesciunt laborum eiusmod. Brunch 3 wolf moon tempor, sunt aliqua put a bird on it squid single-origin coffee nulla assumenda shoreditch et. Nihil anim keffiyeh helvetica, craft beer labore wes anderson cred nesciunt sapiente ea proident. Ad vegan excepteur butcher vice lomo. Leggings occaecat craft beer farm-to-table, raw denim aesthetic synth nesciunt you probably haven't heard of them accusamus labore sustainable VHS.
                    </div>
                  </div>
                </div>
              </div>
              <!-- end: accordion -->

            </div>
          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="tabs">
        <div class="container">
          <div class="row">
            <div class="col-12">

              <nav>
                <div class="nav nav-tabs" id="nav-tab" role="tablist">
                  <a class="nav-item nav-link active" id="nav-home-tab" data-toggle="tab" href="#nav-home" role="tab" aria-controls="nav-home" aria-selected="true">Home</a>
                  <a class="nav-item nav-link" id="nav-profile-tab" data-toggle="tab" href="#nav-profile" role="tab" aria-controls="nav-profile" aria-selected="false">Profile</a>
                  <a class="nav-item nav-link" id="nav-contact-tab" data-toggle="tab" href="#nav-contact" role="tab" aria-controls="nav-contact" aria-selected="false">Contact</a>
                </div>
              </nav>
              <div class="tab-content" id="nav-tabContent">
                <div class="tab-pane fade show active" id="nav-home" role="tabpanel" aria-labelledby="nav-home-tab">Home tab content...</div>
                <div class="tab-pane fade" id="nav-profile" role="tabpanel" aria-labelledby="nav-profile-tab">Profile tab content...</div>
                <div class="tab-pane fade" id="nav-contact" role="tabpanel" aria-labelledby="nav-contact-tab">Contact tab content...</div>
              </div>

            </div>
          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="form">
        <div class="container">
          <div class="row">

            <div class="col-12">
              <div class="form-group">
                <label for="exampleInputEmail1">Email address</label>
                <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Enter email">
                <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
              </div>
            </div>

            <div class="col-12">
              <div class="form-group">
                <label for="exampleSelectField1">Select menu</label>
                <select id="exampleSelectField1">
                  <option selected>Open this select menu</option>
                  <option value="1">One</option>
                  <option value="2">Two</option>
                  <option value="3">Three</option>
                </select>
              </div>
            </div>

            <div class="col-12">
              <div class="form-check">
                <input type="checkbox" class="form-check-input" id="exampleCheck1">
                <label class="form-check-label" for="exampleCheck1">Check me out</label>
              </div>
            </div>

            <div class="col-12">
              <fieldset class="form-group">
                <legend class="col-form-label">Radios</legend>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios1" value="option1" checked>
                  <label class="form-check-label" for="gridRadios1">
                    First radio
                  </label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios2" value="option2">
                  <label class="form-check-label" for="gridRadios2">
                    Second radio
                  </label>
                </div>
                <div class="form-check disabled">
                  <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios3" value="option3" disabled>
                  <label class="form-check-label" for="gridRadios3">
                    Third disabled radio
                  </label>
                </div>
              </fieldset>
            </div>

          </div>
        </div>
      </section>

      <div class="container">
        <div class="border_top"></div>
      </div>

      <section class="section" id="layout">

        <div class="container container_narrow">
          <div class="row">
            <div class="col-12">
              <div class="layout-option">
                Narrow Container
              </div>
            </div>
          </div>
        </div>

        <div class="container">
          <div class="row">
            <div class="col-12">
              <div class="layout-option">
                Container
              </div>
            </div>
          </div>
        </div>

        <div class="container container_wide">
          <div class="row">
            <div class="col-12">
              <div class="layout-option">
                Wide Container
              </div>
            </div>
          </div>
        </div>

      </section>

      <% If _cogCmsPageFolder.SubPages.Any() Then %>
      <!-- start: sub pages -->
      <section class="section bg_secondary">
        <div class="container">

          <div class="row">
            <% For Each pageModel In _cogCmsPageFolder.SubPages %>
              <!--#include file="/COGTemplates/COGCMS/PageModelForList.aspx" -->
            <% Next %>
          </div>

        </div>
      </section>
      <!-- end: sub pages -->
      <% End If %>

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

</body>
</html>
