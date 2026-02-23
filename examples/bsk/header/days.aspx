<!-- centred -->
<bsk-header is="centre-with-burger"
    hamburger="spin"
    offcanvas="main-navigation"
    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
    img-width="183"
    img-height="40">
    <span slot="left-nav">
        <!--#include file="./small-nav-desktop-left.aspx" -->
    </span>
    <span slot="nav"
        class="d-flex gap-3">
        <!--#include file="./small-nav-desktop-right.aspx" -->
    </span>
    <!-- Main Offcanvas Nav : START -->
    <bsk-offcanvas-menu position="left">
        <span slot="nav">
            <!--#include file="./dummy-nav.aspx" -->
        </span>
    </bsk-offcanvas-menu>
    <!-- Main Offcanvas Nav : END -->
</bsk-header>