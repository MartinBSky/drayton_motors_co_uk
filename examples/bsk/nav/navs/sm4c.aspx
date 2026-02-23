<style>

.dropdown-menu {
  /* display: block !important; */
    /* opacity: 0 !important;
    inset: 0px auto auto 0px !important; */
  }

  /* .dropdown-menu:is(.showing, .show) {

    inset: 0px auto auto 0px !important;
  } */

  .dropdown-menu.show {
    /* opacity: 1 !important; */
  }

  .offcanvas-start.show:has(.dd-level-1) {
    width : 990px;
    background-color: red;
}
ul.dropdown-menu.dd-level-1 {}
ul.dropdown-menu.dd-level-1.show {}
ul.dropdown-menu.dd-level-2 {}
ul.dropdown-menu.dd-level-2.show {}
ul.dropdown-menu.dd-level-3 {}
ul.dropdown-menu.dd-level-3.show {}

bsk-header ul.navbar-nav {
    width: 25%;
    background-color: green;
}

ul.dropdown-menu.dd-level-1 {
    display: block !important;
    top: 0;
    /* z-index: -1; */
    transform: translateX(-340px) !important;
    /* position: absolute; */
}


ul.dropdown-menu.dd-level-1.show {
    transform: translateX(340px) !important;
}

ul.dropdown-menu.dd-level-2 {
  display: block !important;
    top: 0;
    /* z-index: -1; */
    transform: translateX(-680px) !important;
    /* position: absolute; */
}
ul.dropdown-menu.dd-level-2.show {
  transform: translateX(340px) !important;
}

ul.dropdown-menu.dd-level-3 {
  display: block !important;
    top: 0;
    /* z-index: -1; */
    transform: translateX(-1080px) !important;
    /* position: absolute; */
}
ul.dropdown-menu.dd-level-3.show {
  transform: translateX(340px) !important;
}

</style>
<ul class="navbar-nav"
@click="testing"
>
    <li class="nav-item">
      <a class="nav-link" href="/">Home </a>
    </li>

    <li class="nav-item dropdown">

      <a
        class="nav-link dropdown-toggle"
        href="/about-us/"
        id="about-dd"
        role="button"
        data-bs-toggle="dropdown"
        aria-haspopup="true"
        aria-expanded="false"
        >About Us
        </a>

      <ul class="dropdown-menu dd-level-1" aria-labelledby="about-dd">
        <li class="nav-item dropdown">
          <a
            class="nav-link dropdown-toggle"
            href="/about-us/"
            id="our-hx-dd"
            role="button"
            data-bs-toggle="dropdown"
            aria-haspopup="true"
            aria-expanded="false"
            >Our History</a
          >
          <ul class="dropdown-menu dd-level-2" aria-labelledby="our-hx-dd">
            <li>
              <a class="dropdown-item" href="/fleet-solutions/fleet-management/"
                >Fleet Management
              </a>
            </li>

            <li class="nav-item dropdown">
              <a
                class="nav-link dropdown-toggle"
                href="/about-us/"
                id="level-three-dd"
                role="button"
                data-bs-toggle="dropdown"
                aria-haspopup="true"
                aria-expanded="false"
                >3rd level</a
              >
              <ul class="dropdown-menu dd-level-3" aria-labelledby="level-three-dd">
                <li>
                  <a class="dropdown-item" href="/fleet-solutions/fleet-management/"
                    >Here i am !
                  </a>
                </li>
              </ul>
            </li>

          </ul>
        </li>

      </ul>
    </li>

    <li class="nav-item">
      <a class="nav-link" href="/contract-hire/">Contract Hire </a>
    </li>

    <li class="nav-item">
      <a class="nav-link" href="/flexi-lease/">Flexi Lease </a>
    </li>

    <li class="nav-item dropdown">
      <a
        class="nav-link dropdown-toggle"
        href="/fleet-solutions/"
        id="fleet-dd"
        role="button"
        data-bs-toggle="dropdown"
        aria-haspopup="true"
        aria-expanded="false"
        >Fleet Solutions</a
      >

      <ul class="dropdown-menu" aria-labelledby="fleet-dd">
        <li>
          <a class="dropdown-item" href="/fleet-solutions/fleet-management/"
            >Fleet Management
          </a>
        </li>

        <li>
          <a class="dropdown-item" href="/fleet-solutions/grey-fleet/"
            >Grey Fleet
          </a>
        </li>

        <li>
          <a class="dropdown-item" href="/fleet-solutions/faqs/">Faqs </a>
        </li>
      </ul>
    </li>

    <li class="nav-item dropdown">
      <a
        class="nav-link dropdown-toggle"
        href="/driver-services/"
        id="driver-dd"
        role="button"
        data-bs-toggle="dropdown"
        aria-haspopup="true"
        aria-expanded="false"
        >Driver Services</a
      >

      <ul class="dropdown-menu" aria-labelledby="driver-dd">
        <li>
          <a class="dropdown-item" href="/driver-services/book-a-service/"
            >Book a Service
          </a>
        </li>

        <li>
          <a class="dropdown-item" href="/driver-services/buy-my-vehicle/"
            >Buy My Vehicle
          </a>
        </li>

        <li>
          <a class="dropdown-item" href="/driver-services/company-car-calculator/"
            >Company Car Calculator
          </a>
        </li>

        <li>
          <a
            class="dropdown-item"
            href="/driver-services/end-of-contract-information/"
            >End of Contract Info
          </a>
        </li>

        <li>
          <a class="dropdown-item" href="/driver-services/guidance-notes/"
            >Guidance Notes
          </a>
        </li>

        <li>
          <a class="dropdown-item" href="/driver-services/travelling-abroad/"
            >Travelling Abroad
          </a>
        </li>
      </ul>
    </li>

    <li class="nav-item">
      <a class="nav-link" href="/short-term-rental/">Short Term Rental </a>
    </li>

    <li class="nav-item">
      <a class="nav-link pe-xl-0" href="/contact-us/">Contact Us </a>
    </li>

    <li class="nav-item">
      <a class="nav-link" href="/locations/1338/southern-motor-contracts-ltd/"
        >Find Us
      </a>
    </li>
  </ul>

  <script>

        window.addEventListener('DOMContentLoaded', (event) => {
          const dropdownElementList =  [...document.querySelectorAll('[data-bs-toggle]')]
          console.log(dropdownElementList)



    });


    function testing(e) {
      if (e.target.closest('ul').classList.contains('dropdown-menu')) {
        e.stopPropagation()
        console.log(`#${e.target.id}`, e.target, e.target.parentElement.querySelector('ul.dropdown-menu'))
        const x = e.target.parentElement.querySelector('ul.dropdown-menu')

        x.addEventListener("transitionstart", () => {
          console.log("transitionstart fired", x);
});

x.addEventListener("transitionend", () => {
  console.log("transitionend end", x);
});
        // const ddMenu = e.target.parentElement.querySelector(`:scope + ul.dropdown-menu`)
        // console.log(ddMenu)
        // const bSDropdown = bootstrap.Dropdown.getInstance(e.target)
        // bSDropdown.reference = ddMenu
        // const bSDropdown = new window.bootstrap.Dropdown(`#${e.target.id}`, {})
        // console.log('bSDropdown', bSDropdown)
        // bSDropdown.show()
      };
      // console.log("testing", e.target, e.target.closest('ul').classList.contains('dropdown-menu'))
    }

    // window.addEventListener('DOMContentLoaded', (event) => {
    //     const dropdownElementList =  [...document.querySelectorAll('.dropdown-toggle')]
    // const dropdownList = dropdownElementList.map(function (dropdownToggleEl) {
    //   return new bootstrap.Dropdown(dropdownToggleEl)
    // })
    // console.log(dropdownList)
    // });
  </script>
