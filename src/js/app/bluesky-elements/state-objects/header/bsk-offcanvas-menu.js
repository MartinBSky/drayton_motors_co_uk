export const bskOffcanvasMenu = {
    backButtonText: "Back",
    position: "left",
    submenuTitles: true,
    mainMenuTitle: "Main Menu",
    targetId: "main-navigation",
    mounted(el) {
        this.addBackButtons(el);
        if (this.submenuTitles) {
            this.addMainMenuTitle(el);
            this.addSubmenuTitles(el);
        }
    },
    addBackButtons(el) {
        // Find all dropdown menus within the component
        const dropdownMenus = el.querySelectorAll(".dropdown-menu");

        dropdownMenus.forEach((menu) => {
            // Check if a back button already exists
            if (menu.querySelector(".bsk-back-btn")) return;

            // Create the back button list item
            const backLi = document.createElement("li");
            backLi.className = "bsk-back-btn-wrapper";

            // Create the back button link
            const backBtn = document.createElement("a");
            backBtn.className = "bsk-back-btn d-inline-block d-xl-none p-3 text-decoration-none fw-bold text-primary";
            backBtn.setAttribute("role", "button");
            backBtn.innerHTML = `<i class="fa-regular fa-angle-left"></i> ${this.backButtonText}`;

            // Add click handler to close the dropdown
            backBtn.addEventListener("click", (e) => {
                e.preventDefault();
                this.closeSubMenu(backBtn);
            });

            backLi.appendChild(backBtn);

            // Insert at the beginning of the dropdown menu
            menu.insertBefore(backLi, menu.firstChild);
        });
    },
    addMainMenuTitle(el) {
        // Find the main navbar-nav element
        const navbarNav = el.querySelector(".navbar-nav");
        if (!navbarNav) return;

        // Check if a main title already exists
        if (navbarNav.querySelector(".bsk-main-menu-title")) return;

        // Create the main menu title list item
        const titleLi = document.createElement("li");
        titleLi.className = "bsk-main-menu-title h4 px-3 py-4 text-uppercase";
        titleLi.textContent = this.mainMenuTitle;

        // Insert at the beginning of the navbar-nav
        navbarNav.insertBefore(titleLi, navbarNav.firstChild);
    },
    addSubmenuTitles(el) {
        // Find all dropdown menus within the component
        const dropdownMenus = el.querySelectorAll(".dropdown-menu");

        dropdownMenus.forEach((menu) => {
            // Check if a title already exists
            if (menu.querySelector(".bsk-submenu-title")) return;

            // Find the dropdown toggle that opens this menu
            const parentDropdownToggle = menu.parentElement.querySelector("[data-bs-toggle='dropdown']");
            if (!parentDropdownToggle) return;

            // Get only direct text from the toggle link (excluding child element text)
            const titleText = Array.from(parentDropdownToggle.childNodes)
                .filter(node => node.nodeType === Node.TEXT_NODE)
                .map(node => node.textContent.trim())
                .join("")
                .trim();

            // Create the title list item
            const titleLi = document.createElement("li");
            titleLi.className = "bsk-submenu-title h4 px-3 py-4 text-uppercase";
            titleLi.textContent = titleText;

            // Insert at the beginning of the dropdown menu
            menu.insertBefore(titleLi, menu.firstChild);
        });
    },
    closeSubMenu(el) {
        const submenu = el.closest(".dropdown-menu");
        if (submenu) {
            const parentDropdownToggle = submenu.parentElement.querySelector("[data-bs-toggle='dropdown']");

            if (parentDropdownToggle) {
                const dropdownInstance = bootstrap.Dropdown.getOrCreateInstance(parentDropdownToggle);
                dropdownInstance.hide();

                // Ensure Bootstrap allows reopening later
                parentDropdownToggle.setAttribute("aria-expanded", "false");
            }
        }
    },
};
