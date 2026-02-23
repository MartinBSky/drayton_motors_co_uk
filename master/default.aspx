<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPage As CogCmsPageModel = CmsPagesService.GetPage("/pages/website-ui/")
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
    <title>Bluesky Master UI Page</title>
    <meta name="description"
        content="#pagedescription#">
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="none,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
        window.dataLayer.push({
        'pageTitle': 'CMS UI Pages'
        });
    </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main mb-5"
            id="main">
            <bsk-page-hero bg-class="bg-dark text-white"
                title="Site UI Guide">
            </bsk-page-hero>
            <bsk-tabs is="accordions"
                tabs="General UI Guide,Card UI Guide,CMS UI Guide,Custom UI Guide"
                active-index="0">
                <div slot="general-ui-guide">
                    <h3 class="text-center my-5">General UI Guide</h3>
                    <section class="bg-light py-4">
                        <div class="container">
                            <h4 class="text-center mb-4">Typography</h4>
                            <div class="row gx-md-5">
                                <div class="col-12 col-md-6">
                                    <h1 class="position-relative border-bottom lh-lg this-font">Heading 1</h1>
                                    <h2 class="position-relative border-bottom lh-lg this-font">Heading 2</h2>
                                    <h3 class="position-relative border-bottom lh-lg this-font">Heading 3</h3>
                                    <h4 class="position-relative border-bottom lh-lg this-font">Heading 4</h4>
                                    <h5 class="position-relative border-bottom lh-lg this-font">Heading 5</h5>
                                    <h6 class="position-relative border-bottom lh-lg this-font">Heading 6</h6>
                                </div>
                                <div class="col-12 col-md-6">
                                    <p class="display-1 border-bottom this-font">Display 1</p>
                                    <p class="display-2 border-bottom this-font">Display 2</p>
                                    <p class="display-3 border-bottom this-font">Display 3</p>
                                    <p class="display-4 border-bottom this-font mb-4">Display 4</p>
                                </div>
                                <div class="col-12 py-4">
                                    <p><strong>Lorem, ipsum dolor</strong> sit amet consectetur adipisicing elit. Ipsum libero ipsam dolores perferendis animi commodi <a href="#">text link</a> repellendus error hic accusamus itaque veniam eveniet, quae explicabo placeat. Cum adipisci iste minima corporis?</p>
                                    <p>Lorem, ipsum dolor sit amet consectetur adipisicing elit. Ipsum libero ipsam dolores perferendis animi commodi repellendus error hic accusamus itaque veniam eveniet</p>
                                    <div>
                                        <small>Small text: Lorem, ipsum dolor sit amet consectetur adipisicing elit. Ipsum libero ipsam dolores perferendis animi commodi repellendus error hic accusamus itaque veniam eveniet</small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>
                    <div class="container mb-5 py-4">
                        <h4 class="text-center mb-4">Buttons, Links & Colours</h4>
                        <p class="text-center mb-5">Buttons used are in the master assets</p>
                        <div class="d-flex flex-wrap gap-3 align-items-center justify-content-between mb-3">
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-primary get-color"></span><span class="d-block text-center small">Primary</span></div>
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-secondary get-color"></span><span class="d-block text-center small">Secondary</span></div>
                        </div>
                        <div class="d-flex flex-wrap gap-3 align-items-center justify-content-between mb-5">
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-success get-color"></span><span class="d-block text-center small">Success</span></div>
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-danger get-color"></span><span class="d-block text-center small">Danger</span></div>
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-warning get-color"></span><span class="d-block text-center small">Warning</span></div>
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-info get-color"></span><span class="d-block text-center small">Info</span></div>
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-light get-color"></span><span class="d-block text-center small">Light</span></div>
                            <div class="flex-grow-1 px-1 pt-1 border bg-white"><span class="d-block p-4 bg-dark get-color"></span><span class="d-block text-center small">Dark</span></div>
                        </div>
                        <hr class="my-5" />
                        <p class="mb-5"><strong style="width: 140px;display: inline-block;">Buttons large: </strong></p>
                        <div class="d-flex flex-wrap gap-3 mb-5 get-button-height">
                            <button class="btn btn btn-lg">Blank</button>
                            <button class="btn btn-primary btn-lg ">Primary</button>
                            <button class="btn btn-secondary btn-lg">Secondary</button>
                            <button class="btn btn-success btn-lg">Success</button>
                            <button class="btn btn-danger btn-lg">Danger</button>
                            <button class="btn btn-warning btn-lg">Warning</button>
                            <button class="btn btn-info btn-lg">Info</button>
                            <button class="btn btn-light btn-lg">Light</button>
                            <button class="btn btn-dark btn-lg">Dark</button>
                            <button class="btn btn-link btn-lg">Link</button>
                        </div>
                        <hr class="my-5" />
                        <p class="mb-5"><strong style="width: 140px;display: inline-block;">Buttons default: </strong></p>
                        <div class="d-flex flex-wrap gap-3 mb-5 get-button-height">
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
                        </div>
                        <hr class="my-5" />
                        <p class="mb-5"><strong style="width: 140px;display: inline-block;">Buttons outline: </strong></p>
                        <div class="d-flex flex-wrap gap-3 mb-5 get-button-height">
                            <button class="btn">Blank</button>
                            <button class="btn btn-outline-primary">Primary</button>
                            <button class="btn btn-outline-secondary">Secondary</button>
                            <button class="btn btn-outline-success">Success</button>
                            <button class="btn btn-outline-danger">Danger</button>
                            <button class="btn btn-outline-warning">Warning</button>
                            <button class="btn btn-outline-info">Info</button>
                            <button class="btn btn-outline-light">Light</button>
                            <button class="btn btn-outline-dark">Dark</button>
                            <button class="btn btn-outline-link">Link</button>
                        </div>
                        <hr class="my-5" />
                        <p class="mb-4"><strong style="width: 140px;display: inline-block;">Buttons small: </strong></p>
                        <div class="d-flex flex-wrap gap-3 mb-5 get-button-height">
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
                        </div>
                        <!-- Add Extra Buttons here -->
                    </div>
                    <section class="bg-light py-4">
                        <div class="container">
                            <h4 class="text-center mb-4">Forms</h4>
                            <div class="form">
                                <h5 class="my-3">Regular Form Fields</h5>
                                <label>Text</label>
                                <input type="text"
                                    class="form-control mb-2"
                                    placeholder="Text Field">
                                <label>Select</label>
                                <select class="form-select mb-2">
                                    <option>Select Field</option>
                                    <option>option 1</option>
                                    <option>option 2</option>
                                    <option>option 3</option>
                                </select>
                                <label>Comments</label>
                                <div class="mb-2">
                                    <textarea name="Comments$Comments"
                                        rows="5"
                                        cols="20"
                                        class="form-control"
                                        placeholder="Text area"></textarea>
                                </div>
                                <label>Datepicker</label>
                                <div class="input-group mb-2">
                                    <span class="input-group-text">
                                        <i class="fa-regular fa-calendar"></i>
                                    </span>
                                    <input type="text"
                                        class="form-control ignore-read-only flatpickr flatpickr-input"
                                        placeholder="Date Picker">
                                </div>
                                <label>Input Group</label>
                                <div class="input-group mb-2">
                                    <input name="regNumber"
                                        type="text"
                                        class="form-control"
                                        placeholder="Your vehicle's registration number"
                                        required="">
                                    <input type="submit"
                                        name="regLookup"
                                        value="Find your vehicle"
                                        class="btn btn-primary">
                                </div>
                                <label>File upload</label>
                                <div class="mb-2">
                                    <input class="form-control"
                                        type="file"
                                        id="formFile">
                                </div>
                                <div class="row">
                                    <div class="col-6">
                                        <div class="form-check">
                                            <input class="form-check-input"
                                                type="checkbox"
                                                value=""
                                                id="flexCheckDefault">
                                            <label class="form-check-label"
                                                for="flexCheckDefault">
                                                Default checkbox
                                            </label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input"
                                                type="checkbox"
                                                value=""
                                                id="flexCheckChecked"
                                                checked>
                                            <label class="form-check-label"
                                                for="flexCheckChecked">
                                                Checked checkbox
                                            </label>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <div class="form-check">
                                            <input class="form-check-input"
                                                type="radio"
                                                name="flexRadioDefault"
                                                id="flexRadioDefault1">
                                            <label class="form-check-label"
                                                for="flexRadioDefault1">
                                                Default radio
                                            </label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input"
                                                type="radio"
                                                name="flexRadioDefault"
                                                id="flexRadioDefault2"
                                                checked>
                                            <label class="form-check-label"
                                                for="flexRadioDefault2">
                                                Default checked radio
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <h5 class="my-3">Form Floating Fields</h5>
                                <div class="form-floating mb-2">
                                    <input type="email"
                                        class="form-control"
                                        id="floatingInput"
                                        placeholder="name@example.com">
                                    <label for="floatingInput">Text Field</label>
                                </div>
                                <div class="form-floating mb-2">
                                    <select class="form-select"
                                        id="floatingSelect"
                                        aria-label="Floating label select example">
                                        <option selected>Open this select menu</option>
                                        <option value="1">option 1</option>
                                        <option value="2">option 2</option>
                                        <option value="3">option 3</option>
                                    </select>
                                    <label for="floatingSelect">Select field</label>
                                </div>
                                <div class="form-floating">
                                    <textarea class="form-control"
                                        placeholder="Leave a comment here"
                                        id="floatingTextarea"></textarea>
                                    <label for="floatingTextarea">Text Area</label>
                                </div>
                            </div>
                        </div>
                    </section>
                    <div class="container py-4">
                        <div class="row">
                            <div class="col-12">
                                <h4 class="text-center mb-4 mb-5">Spacing</h4>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 1</label>
                                    <div class="w-100 bg-dark pt-1 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 2</label>
                                    <div class="w-100 bg-dark pt-2 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 3</label>
                                    <div class="w-100 bg-dark pt-3 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 4</label>
                                    <div class="w-100 bg-dark pt-4 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 5</label>
                                    <div class="w-100 bg-dark pt-5 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 6</label>
                                    <div class="w-100 bg-dark pt-6 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 7</label>
                                    <div class="w-100 bg-dark pt-7 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 8</label>
                                    <div class="w-100 bg-dark pt-8 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 9</label>
                                    <div class="w-100 bg-dark pt-9 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 10</label>
                                    <div class="w-100 bg-dark pt-10 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 11</label>
                                    <div class="w-100 bg-dark pt-11 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 12</label>
                                    <div class="w-100 bg-dark pt-12 get-height"></div>
                                </div>
                                <div class="d-flex flex-column gap-3 align-items-start mb-4">
                                    <label>Spacing 13</label>
                                    <div class="w-100 bg-dark pt-13 get-height"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div slot="card-ui-guide">
                    <h3 class="text-center mt-5">Card UI Guide</h3>
                    <div class="container my-5">
                        <div class="row justify-content-center">
                            <p class="mb-5 text-center"><strong>Vehicle Card</strong></p>
                        </div>
                        <div class="row row-cols-4 justify-content-center">
                            <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
                                runat="server"
                                DataType="UsedCarData"
                                CarsPerPage="1"
                                DynamicPagerID1="PagerBottom"
                                DynamicPagerRangeID1="DynamicPagerRangeTop"
                                Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
                        </div>
                        <hr class="my-5" />
                        <div class="row justify-content-center">
                            <p class="mb-5 text-center"><strong>Location Card</strong></p>
                        </div>
                        <div class="row row-cols-4 justify-content-center">
                            <COG:COGDealerRepeater_V2 ID="FindUsRepeater"
                                runat="server"
                                NumberOfResults="1"
                                Template="/COGTemplates/Dealer/FindUsRepeater.ascx" />
                        </div>
                        <hr class="my-5" />
                        <div class="row justify-content-center">
                            <p class="mb-5 text-center"><strong>Offer Card</strong></p>
                        </div>
                        <div class="row row-cols-4 justify-content-center">
                            <bsk-offer-card img-src="https://bluesky-cogcms.cdn.imgeng.in/media/69471/volkswagen-eastbourne.jpg"
                                title="Example Offer Title"
                                offer-url="/master/default.aspx"
                                offer-text="Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris neque libero, aliquam non neque ac, interdum vulputate ante. Aliquam quis gravida libero. Integer nisi mauris, molestie congue iaculis eget, suscipit vitae lectus. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia curae; Donec ornare enim in ligula viverra, vel ullamcorper lacus egestas."
                                offer-price="£19,999"
                                button-text="View Offer">
                            </bsk-offer-card>
                        </div>
                    </div>
                </div>
                <div slot="cms-ui-guide">
                    <h3 class="text-center mt-5">CMS UI Guide</h3>
                    <% modifyAndRenderGrid(_cogCmsPage.Grid) %>
                </div>
                <div slot="custom-ui-guide">
                    <h3 class="text-center mt-5">Custom UI Guide</h3>
                    <p class="text-center mb-5">For any CMS UI options that are not in the standard CMS UI Guide (site specific).</p>
                </div>
            </bsk-tabs>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <style>
        .get-height {
            position: relative;
        }

        .this-font {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .this-font-details {
            font-size: 20px;
            font-weight: bold;
        }
    </style>
    <script>
        $( document ).ready(function() {  

            $( ".get-height" ).each(function() {
                var thisHeightRem = parseFloat($(this).outerHeight()) * 0.0625;
                var thisHeight = "<span> - " + thisHeightRem + "rem / " + $(this).outerHeight() + "px</span>"
                if ($(this).outerHeight() > 0) {
                    $(this).prev("label").append(thisHeight);
                } else {
                    $(this).prev("label").append(" - (Not Set)");
                }
            });

            $(".get-button-height").each(function() {
                var buttonHeight = "<span> - " + $(this).find(".btn").outerHeight() + "px (button height)</span>"
                if ($(this).outerHeight() > 0) {
                    $(this).prev("p").append(buttonHeight);
                }
            });

            $(".get-color").each(function() {
            var bgColor = $(this).data('bs-color') || $(this).css('background-color');
            $(this).next("span").append("<span> - " + bgColor + "</span>")  
            });

            $( ".this-font" ).each(function() {
            var fontSize = $(this).css('font-size');   
            var fontSizeRem = parseFloat(fontSize) * 0.0625;
            $(this).append("<span class='this-font-details small float-end opacity-25'>" + fontSizeRem + "rem / " + fontSize + "</span>")  

            });


            // 0.0625
        });
        </script>
</body>

</html>