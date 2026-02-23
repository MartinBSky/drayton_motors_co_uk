<a class="skippy visually-hidden visually-hidden-focusable"
    href="#main"><span class="skippy__text">Skip to main
        content</span></a>
<!--#include file="/inc/tracking/tracking-body.aspx" -->
<bsk-holiday-special holiday="christmas"
    logo="true">
</bsk-holiday-special>
<header class="shadow-sm header header_theme_default">
    <bsk-header-top>
        <span slot="left-nav">
            <!--#include file="/inc/components/header-socials.aspx" -->
        </span>
        <span slot="right-nav"
            class="ms-auto">
            <ul class="nav text-white">
                <li class="nav-item me-4">
                    <a href="/"
                        class="text-decoration-none text-white">Latest News</a>
                </li>
                <li class="nav-item me-4">
                    <a href="/"
                        class="text-decoration-none text-white">Careers</a>
                </li>
                <li class="nav-item me-4">
                    <a href="/"
                        class="text-decoration-none text-white">Contact Us</a>
                </li>
                <li class="nav-item me-0 flex-c">
                    <bsk-dealer-finder-toggler text="Dealer Finder"></bsk-dealer-finder-toggler>
                </li>
            </ul>
        </span>
    </bsk-header-top>
    <bsk-header hamburger="spin"
        expand="navbar-expand-xl"
        img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
        img-width="183"
        img-height="40">
        <span slot="shortlist"
            class="flex-c gap-2">
            <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
            <bsk-dealer-finder-toggler icon-class="text-primary"></bsk-dealer-finder-toggler>
        </span>
        <!--<slot name="franchises"></slot>-->
        <span slot="nav"
            class="ms-auto">
            <!--#include file="/inc/components/nav.aspx" -->
        </span>
    </bsk-header>
    <%-- Dealer Finder One Grid - Commented Out by Default --%>
    <%-- <!--#include file="/inc/components/header-dealer-finder.aspx" --> --%>
    <%-- Dealer Finder with Tabs --%>
    <!--#include file="/inc/components/header-dealer-finder-tabs.aspx" -->
</header>