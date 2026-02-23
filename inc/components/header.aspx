<a class="skippy visually-hidden visually-hidden-focusable" href="#main"><span class="skippy__text">Skip to main
    content</span></a>

<!--#include file="/inc/tracking/tracking-body.aspx" -->

<header class="shadow-sm header header_theme_default">

  <bsk-header-top>

    <span slot="left-nav">
      <img class="img-fluid w-100" src="/_dev/dennis-horton/skoda-logo.png" alt="skoda logo">
      <!-- <bsk-header-top-socials  facebook="https://www.facebook.com/BlueskyInteractive"
        twitter="https://twitter.com/Bluesky_Int" instagram="https://www.instagram.com/blueskyinteractive/">
      </bsk-header-top-socials> -->
    </span>

    <span slot="right-nav" class="ms-auto">
      <div class="d-flex flex-nowrap gap-3 py-1">
        <div class="tiny-search input-group mb-0 flex-grow-1 flex-shrink-1">
          <style>
            .tiny-search :is(input, .input-group-text) {
              background-color: transparent;
              border-color: transparent;
              border-bottom-color: var(--bs-white);
            }

            .tiny-search input::placeholder {
              font-size: var(--bsk-font-size-6, 80%);
              color: var(--bs-white);
            }
          </style>
          <span class="input-group-text p-1" id="tiny-search"><i class="fa-regular fa-magnifying-glass me-1 text-white"></i></span>
          <input type="text" class="form-control p-1 pe-5" placeholder="Search your model or vehicle..." aria-label="Username" aria-describedby="tiny-search">
        </div>
        <ul class="nav text-white flex-grow-0 flex-shrink-0 align-items-end">
          <!-- <li class="nav-item me-4">
            <a href="/" class="text-decoration-none text-white">Latest News</a>
          </li> -->
          <li class="nav-item me-4">
            <a href="/" class="text-decoration-none text-white"><i class="fa-regular fa-location-dot me-1"></i> Find Us</a>
          </li>
          <li class="nav-item me-0">
            <a href="/" class="text-decoration-none text-white"><i class="fa-regular fa-circle-phone me-1"></i> Contact Us</a>
          </li>
        </ul>
      </div>
    </span>

  </bsk-header-top>

  <bsk-header hamburger="spin" expand="navbar-expand-xl"
    img-src="/_dev/dennis-horton/dh-logo.png" img-width="114" img-height="83">
    <!-- <span slot="shortlist">
      <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
    </span> -->
    <span slot="nav" class="ms-auto">
      <!--#include file="/inc/components/nav.aspx" -->
    </span>
  </bsk-header>

</header>