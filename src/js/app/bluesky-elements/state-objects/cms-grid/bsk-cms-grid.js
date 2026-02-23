export const bskCmsGrid = {
    init(el) {
        this.setAnchorLinkGroupsToSticky(el);
        this.queryAndModifySideBars(el);
        this.wrapInlineImageAndVideoCopyInDiv(el);
        this.removeEmptyPTags(el);
        this.initSlickSliderOnGalleries(el);
    },
    debounce(passedFunc, timeoutLength = 100) {
        let timeoutFunc;
        window.addEventListener("resize", () => {
            clearTimeout(timeoutFunc);
            timeoutFunc = setTimeout(() => passedFunc(), timeoutLength);
        });
    },
    initSlickSliderOnGalleries(el) {
        const galleriesToInit = [
            ...el.querySelectorAll(
                "div:not(.grid, .logos) > .container div:not(.gallery-1-slide) > .image-gallery .image-gallery__ul"
            ),
        ];
        if (galleriesToInit.length === 0) return;
        galleriesToInit.forEach((gallery) => this.initGallerySlider(gallery));
    },

    initGallerySlider(gallery) {
        const responsive = this.setAdditionalRespObject(
            this.calculateNumberOfSlides(gallery)
        );
        this.debounce(() => $(gallery).slick("refresh"), 500);

        $(gallery).slick({
            dots: true,
            speed: 300,
            infinite: false,
            slidesToShow: 1,
            slidesToScroll: 1,
            mobileFirst: true,
            lazyLoad: "ondemand",
            arrows: true,
            prevArrow:
                '<button class="carousel-control-prev" type="button"><span class="carousel-control-prev-icon" aria-hidden="true"></span><span class="visually-hidden">Previous</span></button>',
            nextArrow:
                '<button class="carousel-control-next" type="button"><span class="carousel-control-next-icon" aria-hidden="true"></span><span class="visually-hidden">Next</span></button>',
            responsive: responsive,
        });
    },

    setAdditionalRespObject(numOfSlides) {
        const responsive = [];
        if (numOfSlides < 2) return;

        if (numOfSlides > 2) {
            responsive.push({
                breakpoint: 1080,
                settings: {
                    slidesToShow: 3,
                    slidesToScroll: 3,
                    arrows: true,
                },
            });
        }

        if (numOfSlides > 3) {
            console.log("numOfSlides", numOfSlides);
            responsive.push({
                breakpoint: 1450,
                settings: {
                    slidesToShow: 4,
                    slidesToScroll: 4,
                    arrows: true,
                },
            });
        }

        return responsive;
    },

    calculateNumberOfSlides(gallery) {
        const slides = gallery.querySelectorAll("li");
        return slides.length;
    },

    removeEmptyPTags(el) {
        const textAreas = el.querySelectorAll(".advanced__textarea");
        if (textAreas.length === 0) return;
        textAreas.forEach((textArea) => {
            const pTags = textArea.querySelectorAll("p");
            if (pTags.length === 0) return;
            pTags.forEach(
                (pTag) => pTag.textContent.trim() === "" && pTag.remove()
            );
        });
    },
    setAnchorLinkGroupsToSticky(el) {
        const linkGroups = el.querySelectorAll(
            ".anchor-link-group .link-group"
        );
        if (linkGroups.length === 0) return;
        linkGroups.forEach((linkGroup) => this.setSticky(linkGroup));
    },
    setSticky(linkGroup) {
        setTimeout(() => {
            const rect = linkGroup.getBoundingClientRect();
            const initElOffsetTop = rect.top.toFixed();
            document.addEventListener("scroll", () => {
                linkGroup.classList[
                    window.scrollY <= initElOffsetTop ? "remove" : "add"
                ]("sticky");
            });
        }, 1000);
    },
    queryAndModifySideBars(el) {
        const sidebarSmall = el.querySelectorAll(".sidebar-small");
        if (sidebarSmall.length === 0) return;
        sidebarSmall.forEach((sidebar) =>
            this.modifySideBarColClasses(sidebar)
        );
    },
    modifySideBarColClasses(sidebar) {
        const smallCol = sidebar.querySelector(".col-lg-4");
        const largeCol = sidebar.querySelector(".col-lg-8");
        smallCol.classList.replace("col-lg-4", "col-lg-2");
        largeCol.classList.replace("col-lg-8", "col-lg-10");
    },
    wrapInlineImageAndVideoCopyInDiv(el) {
        const wrappedInlineImageAndVideoEls = [
            ...el.querySelectorAll(
                ".wrapped-inline-image, .wrapped-inline-video"
            ),
        ];
        if (wrappedInlineImageAndVideoEls.length === 0) return;
        wrappedInlineImageAndVideoEls.forEach((wrappedInlineImageAndVideoEl) =>
            this.moveNonImageElsInsideWrappingDiv(wrappedInlineImageAndVideoEl)
        );
    },
    moveNonImageElsInsideWrappingDiv(wrappedInlineImageAndVideoEl) {
        const nonImageElements = [
            ...wrappedInlineImageAndVideoEl.querySelectorAll(
                ":scope > *:not(.inline-block:has(img, iframe))"
            ),
        ];
        const fragment = document.createDocumentFragment();
        const wrappingDiv = document.createElement("div");
        wrappingDiv.classList.add("js-injected-wrapping-div");
        fragment.appendChild(wrappingDiv);
        nonImageElements.forEach((wrappedInlineImageAndVideoEl) =>
            wrappingDiv.appendChild(wrappedInlineImageAndVideoEl)
        );
        wrappedInlineImageAndVideoEl.appendChild(fragment);
    },
};
