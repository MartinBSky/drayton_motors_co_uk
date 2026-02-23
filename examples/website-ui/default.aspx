<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Website UI")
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
    <meta haddingttp-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title>Website Ui</title>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="noindex,nofollow,noimageindex,noydir,noarchive,nosnippet">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main dev"
            id="main">
            <section class="container">
                <h2>Typography</h2>
                <h1>h1</h1>
                <h2>h2</h2>
                <h3>h3</h3>
                <h4>h4</h4>
                <h5>h5</h5>
                <h6>h6</h6>
                <p>P Tag: Lorem, ipsum dolor sit amet consectetur adipisicing elit. Ipsum libero ipsam dolores perferendis animi commodi repellendus error hic accusamus itaque veniam eveniet, quae explicabo placeat. Cum adipisci iste minima corporis?
                    Commodi recusandae nam laborum nisi molestiae! Exercitationem error velit natus earum, voluptatum excepturi nisi, eligendi doloribus animi ipsa quibusdam modi. Dolorem temporibus maiores dolor repellat nisi. Blanditiis eos qui rerum?</p>
                <div>
                    <small>Small</small>
                </div>
                <div>
                    <span>Code Example: </span><code>console.log("hello world!")</code>
                </div>
                <div>
                    <pre>Pre</pre>
                </div>
            </section>
            <section class="container">
                <h2>Buttons & Links</h2>
                <p>Buttons used are in the master assets</p>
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
                <!-- Add Extra Buttons here -->
            </section>
            <section class="container">
                <h2>Components</h2>
                <div>
                    <h3>Car Repeat</h3>
                    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 row-cols-xxl-4">
                        <bsk-remove-repeater-div>
                            <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
                                runat="server"
                                DataType="UsedCarData"
                                CarsPerPage="1"
                                Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
                        </bsk-remove-repeater-div>
                    </div>
                </div>
            </section>
            <section class="container">
                <h2>Cog Cms</h2>
                <% modifyAndRenderGrid(_cogCmsPageFolder.Grid) %>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>