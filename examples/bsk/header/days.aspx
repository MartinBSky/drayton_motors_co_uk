<!-- centred -->
<bsk-header is="centre-with-burger"
    hamburger="spin"
    offcanvas="header-navigation"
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
    <div class="offcanvas offcanvas-end"
        tabindex="-1"
        id="header-navigation"
        aria-labelledby="header-navigationLabel">
        <div class="offcanvas-header">
            <h5 id="header-navigationLabel">Offcanvas right</h5>
            <button type="button"
                class="btn-close text-reset"
                data-bs-dismiss="offcanvas"
                aria-label="Close"></button>
        </div>
        <div class="offcanvas-body">
            <!--#include file="/inc/components/nav.aspx" -->
        </div>
    </div>
    <!-- Main Offcanvas Nav : END -->
</bsk-header>