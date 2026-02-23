<style>
    .navbar .megamenu {
      padding: 1rem;
    }

    @media (max-width: 991px) {
      .navbar.fixed-top .navbar-collapse,
      .navbar.sticky-top .navbar-collapse {
        overflow-y: auto;
        max-height: 90vh;
        margin-top: 10px;
      }
    }

    @media all and (min-width: 992px) {
      .navbar .has-megamenu {
        position: static !important;
      }
      .navbar .megamenu {
        left: 0;
        right: 0;
        width: 100%;
        margin-top: 0;
      }
    }
  </style>
<ul class="navbar-nav">
  <li class="nav-item dropdown">
    <a
      class="nav-link dropdown-toggle"
      href="#"
      id="navBaringDropdown"
      role="button"
      data-bs-toggle="dropdown"
      aria-expanded="false"
    >
      Dropdown
    </a>
    <ul class="dropdown-menu" aria-labelledby="navBaringDropdown">
      <li><a class="dropdown-item" href="#">Action</a></li>
      <li><a class="dropdown-item" href="#">Another action</a></li>
      <li><hr class="dropdown-divider" /></li>
      <li><a class="dropdown-item" href="#">Something else here</a></li>
    </ul>
  </li>
  <li class="nav-item dropdown">
    <a
      class="nav-link dropdown-toggle"
      href="/used-cars/"
      id="used-car-dd"
      role="button"
      data-bs-toggle="dropdown"
      aria-haspopup="true"
      aria-expanded="false"
    >
      DD Overlay
    </a>

    <ul class="dropdown-menu" aria-labelledby="used-car-dd">
      <li>
        <a class="dropdown-item" href="/advanced-search/"> Advanced Search </a>
      </li>
      <li>
        <a class="dropdown-item" href="/used-cars/"> Used Car Results </a>
      </li>
      <li>
        <a class="dropdown-item" href="/used-cars/default-ivendi.aspx">
          Used Car Results (ivendi)
        </a>
      </li>
      <li>
        <a class="dropdown-item" href="/used-cars/default-codeweavers.aspx">
          Used Car Results (Codeweavers)
        </a>
      </li>
      <li>
        <hr class="dropdown-divider d-none d-xl-block" />
      </li>

      <li>
        <a class="dropdown-item" href="/valuation/basic-valuation/">
          Valuation <span class="text-muted">&raquo;</span>
        </a>
        <ul class="dropdown-menu dropdown-submenu">
          <li>
            <a class="dropdown-item" href="/valuation/basic-valuation/">
              Single-Step Valuation (basic)
            </a>
          </li>
          <li>
            <a class="dropdown-item" href="/valuation/single-step-valuation/">
              Single-Step Valuation (with VRM lookup)
            </a>
          </li>
          <li>
            <a class="dropdown-item" href="/valuation/multi-step-valuation/">
              Multi-Step Valuation
            </a>
          </li>
          <li>
            <a
              class="dropdown-item"
              href="/valuation/multi-step-valuation-advanced/"
            >
              Multi-Step Valuation (Advanced)
            </a>
          </li>
          <li>
            <a class="dropdown-item" href="/valuation/cap-valuation/">
              CAP Valuation
            </a>
          </li>
          <li>
            <a
              class="dropdown-item"
              href="/valuation/cap-valuation-commercial/"
            >
              CAP Valuation (Commercial)
            </a>
          </li>
        </ul>
      </li>
    </ul>
  </li>
  <li class="nav-item dropdown has-megamenu">
    <a
      class="nav-link dropdown-toggle"
      href="#"
      data-bs-toggle="dropdown"
    >
      Mega Menu
    </a>

    <div class="dropdown-menu megamenu" role="menu" data-bs-popper="none">
      <div class="row g-3">
        <div class="col-lg-3 col-6">
          <div class="col-megamenu">
            <h6 class="title">Title Menu One</h6>
            <ul class="list-unstyled">
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
            </ul>
          </div>
          <!-- col-megamenu.// -->
        </div>
        <!-- end col-3 -->
        <div class="col-lg-3 col-6">
          <div class="col-megamenu">
            <h6 class="title">Title Menu Two</h6>
            <ul class="list-unstyled">
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
            </ul>
          </div>
          <!-- col-megamenu.// -->
        </div>
        <!-- end col-3 -->
        <div class="col-lg-3 col-6">
          <div class="col-megamenu">
            <h6 class="title">Title Menu Three</h6>
            <ul class="list-unstyled">
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
            </ul>
          </div>
          <!-- col-megamenu.// -->
        </div>
        <div class="col-lg-3 col-6">
          <div class="col-megamenu">
            <h6 class="title">Title Menu Four</h6>
            <ul class="list-unstyled">
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
              <li><a href="#">Custom Menu</a></li>
            </ul>
          </div>
          <!-- col-megamenu.// -->
        </div>
        <!-- end col-3 -->
      </div>
      <!-- end row -->
    </div>
  </li>
  <li class="nav-item"><a class="nav-link" href="#"> Menu item </a></li>
  <li class="nav-item">
    <a class="nav-link pe-xl-0" href="/contact-us/"> Contact Us </a>
  </li>
</ul>