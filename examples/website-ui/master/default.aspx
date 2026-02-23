<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Master")
  ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
  ReadOnly _cogCmsInlineOffers As List(Of CogCmsOfferInline) = CmsOffersService.GetInlineOffersByTag("")
  ReadOnly _cogCmsOffers As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("")
  ReadOnly _cogCmsNewCarsSection As CogCmsNewCarsSection = CmsNewCarService.GetNewCarsSection()
  ReadOnly _cogCmsNewsSection As CogCmsNewsSection = CmsNewsService.GetNewsSection(9)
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
    <% End If %>
    <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageTitle': 'Page - <%=_cogCmsPageFolder.Title %>'
    });
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->

    <main class="main" id="main">
      <div class="py-5 bg-white mb-4">
        <div class="container-fluid px-lg-5">
            <div class="row row align-items-sm-center">
                <div class="col-12">
                    <h1 class="text-capitalize text-center">
                        <%=_cogCmsPageFolder.Title %>
                    </h1>
                </div>
            </div>
        </div>
    </div>

        <!--#include file="./containers.aspx" -->
        <!--#include file="./typography-2.aspx" -->
          <!--#include file="./spacing.aspx" -->
      <!-- start: page content -->
      <section class="section">

      <div class="bg-white pt-4">

        <section class="container mb-5 py-4">
          <h2 class="text-center mb-4 text-primary text-uppercase">Buttons, Links & Colours</h2>
          <p class="text-center mb-5">Buttons used are in the master assets</p>

          <div class="row justify-content-between mb-5">
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-primary get-color"></span><span class="d-block text-center">Primary</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-secondary"></span><span class="d-block text-center">Secondary</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-success"></span><span class="d-block text-center">Success</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-danger"></span><span class="d-block text-center">Danger</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-warning"></span><span class="d-block text-center">Warning</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-info"></span><span class="d-block text-center">Info</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-light"></span><span class="d-block text-center">Light</span></div>
            <div class="col-auto px-1 pt-1 border bg-white"><span class="d-block p-4 bg-dark"></span><span class="d-block text-center">Dark</span></div>
          </div>

          <p class="mb-5 get-height"><strong style="width: 140px;display: inline-block;">Buttons large: </strong>
            <button class="btn btn btn-lg">Blank</button>
            <button class="btn btn-primary btn-lg">Primary</button>
            <button class="btn btn-secondary btn-lg">Secondary</button>
            <button class="btn btn-success btn-lg">Success</button>
            <button class="btn btn-danger btn-lg">Danger</button>
            <button class="btn btn-warning btn-lg">Warning</button>
            <button class="btn btn-info btn-lg">Info</button>
            <button class="btn btn-light btn-lg">Light</button>
            <button class="btn btn-dark btn-lg">Dark</button>
            <button class="btn btn-link btn-lg">Link</button>
            </p>
          <p class="mb-5 get-height"><strong style="width: 140px;display: inline-block;">Buttons default: </strong>
          <button class="btn">Blank</button>
          <button class="btn btn-primary">Primary</button>
          <button class="btn btn-secondary">Secondary</button>
          <button class="btn btn-success">Success</button>
          <button class="btn btn-danger">Danger</button>
          <button class="btn btn-warning">Warning</button>
          <button class="btn btn-info">Info</button>
          <button class="btn btn-light">Light</button>
          <button class="btn btn-dark">Dark</button>
          <button class="btn btn-link">Link</button>
          </p>
          <p class="mb-4 get-height"><strong style="width: 140px;display: inline-block;">Buttons small: </strong>
          <button class="btn btn btn-sm">Blank</button>
          <button class="btn btn-primary btn-sm">Primary</button>
          <button class="btn btn-secondary btn-sm">Secondary</button>
          <button class="btn btn-success btn-sm">Success</button>
          <button class="btn btn-danger btn-sm">Danger</button>
          <button class="btn btn-warning btn-sm">Warning</button>
          <button class="btn btn-info btn-sm">Info</button>
          <button class="btn btn-light btn-sm">Light</button>
          <button class="btn btn-dark btn-sm">Dark</button>
          <button class="btn btn-link btn-sm">Link</button>
          </p>
          <!-- Add Extra Buttons here -->
        </section>
        <hr class="my-4">


        <section class="container mb-4 py-4">
          <h2 class="text-center mb-4 text-primary text-uppercase">Forms</h2>

          <div class="form">
            <h3 class="my-3">Regular Form Fields</h3>
            <label>Text</label>
            <input type="text" class="form-control mb-2" placeholder="Text Field">
            <label>Select</label>
            <select class="form-select mb-2">
              <option>Select Field</option>
              <option>option 1</option>
              <option>option 2</option>
              <option>option 3</option>
            </select>
            <label>Comments</label>
            <div class="mb-2">
              <textarea name="Comments$Comments" rows="5" cols="20" class="form-control"  placeholder="Text area"></textarea>
            </div>
            <label>Datepicker</label>
              <div class="input-group mb-2">

                <span class="input-group-text">
                  <i class="fa-regular fa-calendar"></i>
                </span>
                <input type="text" class="form-control ignore-read-only flatpickr flatpickr-input" placeholder="Date Picker">
              </div>

              <label>Input Group</label>
              <div class="input-group mb-2">
                <input name="regNumber" type="text" class="form-control" placeholder="Your vehicle's registration number" required="">
                <input type="submit" name="regLookup" value="Find your vehicle" class="btn btn-primary">
              </div>

              <label>File upload</label>
              <div class="mb-2">
                <input class="form-control" type="file" id="formFile">
              </div>

              <div class="row">
                <div class="col-6">
                  <div class="form-check">
                    <input class="form-check-input" type="checkbox" value="" id="flexCheckDefault">
                    <label class="form-check-label" for="flexCheckDefault">
                      Default checkbox
                    </label>
                  </div>
                  <div class="form-check">
                    <input class="form-check-input" type="checkbox" value="" id="flexCheckChecked" checked>
                    <label class="form-check-label" for="flexCheckChecked">
                      Checked checkbox
                    </label>
                  </div>
                </div>
                <div class="col-6">
                  <div class="form-check">
                    <input class="form-check-input" type="radio" name="flexRadioDefault" id="flexRadioDefault1">
                    <label class="form-check-label" for="flexRadioDefault1">
                      Default radio
                    </label>
                  </div>
                  <div class="form-check">
                    <input class="form-check-input" type="radio" name="flexRadioDefault" id="flexRadioDefault2" checked>
                    <label class="form-check-label" for="flexRadioDefault2">
                      Default checked radio
                    </label>
                  </div>
                </div>
              </div>

              <h3 class="my-3">Form Floating Fields</h3>
              <div class="form-floating mb-2">
                <input type="email" class="form-control" id="floatingInput" placeholder="name@example.com">
                <label for="floatingInput">Text Field</label>
              </div>
              <div class="form-floating mb-2">
                <select class="form-select" id="floatingSelect" aria-label="Floating label select example">
                  <option selected>Open this select menu</option>
                  <option value="1">option 1</option>
                  <option value="2">option 2</option>
                  <option value="3">option 3</option>
                </select>
                <label for="floatingSelect">Select field</label>
              </div>
              <div class="form-floating">
                <textarea class="form-control" placeholder="Leave a comment here" id="floatingTextarea"></textarea>
                <label for="floatingTextarea">Text Area</label>
              </div>

          </div>
        </section>

        <hr class="my-4">

        <hr class="my-4">


        <div class="container py-4">
          <div class="row">
            <div class="col-12">
              <h2 class="text-center mb-4 text-primary text-uppercase mb-5">Tabs</h2>


        <ul class="nav nav-tabs nav-pills d-flex justify-content-center mb-4" id="myTab" role="tablist">
          <li class="nav-item" role="presentation">
            <button class="nav-link active" id="home-tab" data-bs-toggle="tab" data-bs-target="#home" type="button" role="tab" aria-controls="home" aria-selected="true">Home</button>
          </li>
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="profile-tab" data-bs-toggle="tab" data-bs-target="#profile" type="button" role="tab" aria-controls="profile" aria-selected="false">Profile</button>
          </li>
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="contact-tab" data-bs-toggle="tab" data-bs-target="#contact" type="button" role="tab" aria-controls="contact" aria-selected="false">Contact</button>
          </li>
        </ul>
        <div class="tab-content" id="myTabContent">
          <div class="tab-pane fade show active" id="home" role="tabpanel" aria-labelledby="home-tab">
            This is some placeholder content the Home tab's associated content. Clicking another tab will toggle the visibility of this one for the next. The tab JavaScript swaps classes to control the content visibility and styling. You can use it with tabs, pills, and any other .nav-powered navigation.
          </div>
          <div class="tab-pane fade" id="profile" role="tabpanel" aria-labelledby="profile-tab">
            This is some placeholder content the Profile tab's associated content. Clicking another tab will toggle the visibility of this one for the next. The tab JavaScript swaps classes to control the content visibility and styling. You can use it with tabs, pills, and any other .nav-powered navigation.
          </div>
          <div class="tab-pane fade" id="contact" role="tabpanel" aria-labelledby="contact-tab">
            This is some placeholder content the Contact tab's associated content. Clicking another tab will toggle the visibility of this one for the next. The tab JavaScript swaps classes to control the content visibility and styling. You can use it with tabs, pills, and any other .nav-powered navigation.
          </div>
        </div>

            </div>
          </div>
        </div>




        <hr class="my-4">
        <!-- Car Repeater Carousel -->
        <section class="py-5">
          <div class="container-fluid">
            <h2 class="text-center mb-4 text-primary text-uppercase">Repeaters</h2>
            <h3 class="text-center mb-4 text-primary text-uppercase">Featured Cars</h3>
            <div class="carousel carousel-dark card-carousel slick">
              <cog:cogdynamicrepeater_v1
                id="Repeater_Carousel"
                runat="server"
                datatype="UsedCarData"
                carsperpage="8"
                template="/COGTemplates/Vehicles/FeaturedCars.ascx"
                orderby="DATEADDED"
                orderbydirection="DESC"
                ShowOnlyCarsWithImages="True"
              />
            </div>
            <h3 class="text-center mb-4 text-primary text-uppercase">Car Repeat</h3>
            <div class="carousel carousel-dark card-carousel slick">
              <cog:cogdynamicrepeater_v1
                id="Repeater_Carousel2"
                runat="server"
                datatype="UsedCarData"
                carsperpage="8"
                template="/COGTemplates/Vehicles/CarRepeat.ascx"
                orderby="DATEADDED"
                orderbydirection="DESC"
                ShowOnlyCarsWithImages="True"
              />
            </div>

            <h3 class="text-center mb-4 text-primary text-uppercase">CMS Offers</h3>

            <div class="carousel carousel-dark card-carousel slick">
              <div>
            <% If _cogCmsOffersSection.Offers.Any() Then %>
              <% For each offer In _cogCmsOffersSection.Offers %>
                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
              <% Next %>
            <% End If %>
          </div>
          </div>

          <% If _cogCmsNewsSection.NewsItems.Any() Then %>
          <h3 class="text-center mb-4 text-primary text-uppercase">CMS News</h3>

          <div class="slider">
          <% For each newsArticle In _cogCmsNewsSection.NewsItems %>
            <!--#include file="/COGTemplates/COGCMS/News/NewsItemForList.aspx" -->
          <% next %>
          </div>
          <%End If%>

          </div>
        </section>
        <hr>
        <div class="container text-center py-3">

        <h1>COG CMS Grid</h1>
        </div>

        <%
        If Not String.IsNullOrEmpty(_cogCmsPageFolder.Grid) Then
          Response.Write(_cogCmsPageFolder.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
        End If
        %>
      </section>
      <!-- end: page content -->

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
      </div>
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <style>
    .get-height {
      position: relative;
    }
    .this-height {
      position: absolute;
      top: calc(50% - 20px);
      right: -46px;
      height: 40px;
      width: 40px;
      background: #fff;
      border-radius: 50%;
      text-align: center;
      line-height: 40px;
      box-shadow: 0 0 5px #0000002e;
      font-size: 12px;
    }
    .this-font {
      /* display: flex;
      align-items: center;
      justify-content: space-between; */
      /* display: grid;
    grid-template-columns: 1fr minmax(250px, auto); */
    }
    .this-font-details {
      font-size: 20px;
      font-weight: bold;
    }
  </style>
  <script>
  // $( document ).ready(function() {

  //   $( ".get-height" ).each(function() {
  //     const thisHeight = "<span class='this-height'>" + $(this).outerHeight() + "px</span>"
  //     $(this).append(thisHeight)
  //     console.log($(this).attr('class'))
  //   });
  // });
  </script>
</body>
</html>