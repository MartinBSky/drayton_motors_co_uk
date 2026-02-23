import { baseProps } from "./base-props.js";

export const bskVehicleCardImgCarousel = {
    ...baseProps,
    imgsForCarousel: [],
    imgsToRender: [],
    imgsWhenInit: [],
    imgsWhenActivated: [],
    hasOneVehicleImage: false,
    imagesHaveLoaded : false,
    activeItem: 0,
    cogNoImgSrc : '/COGNoImage/noimage(300).jpg',
    itemsEl: null,

    init(el) {

        this.vehicleCardDataGenerator(el);
        this.assignItemsEl(el)
        this.initImages();
        // requestAnimationFrame(() => this.$refs.carousel.scrollLeft = 0);

    },

    assignItemsEl(el) {
        this.itemsEl = this.$refs.carousel

        if (!this.itemsEl) {
            console.error("itemsEl is not defined in this bskVehicleCardImgCarousel: ", el);
            return;
        }

    },
    scrollByOne(amount = 1) {

        this.loadAllImages();

        this.activeItem += amount;

        if (this.activeItem === this.imgsForCarousel.length) {

            this.activeItem = 0;
            this.scrollToIndex(0);
            return

        }

        this.itemsEl.scrollBy({
            left: amount * this.itemsEl.clientWidth,
            behavior: "smooth",
        })

    },
    scrollToIndex(index) {

        this.loadAllImages();

        this.activeItem = index;

        this.itemsEl.scrollTo({
            left: index * this.itemsEl.clientWidth,
        })

    },
    initImages() {

        this.imgsWhenActivated = this.imgsForCarousel.filter((img, i) => i === 0 || !img.includes("noimage"))
        this.imgsWhenInit = this.imgsWhenActivated.map((img, i) => i === 0 ? img : this.cogNoImgSrc);
        this.imgsToRender = this.imgsWhenInit;
        this.hasOneVehicleImage = this.imgsToRender.length === 1;

    },
    loadAllImages() {

        if (!this.imagesHaveLoaded) {
            this.imgsToRender = this.imgsWhenActivated
            this.imagesHaveLoaded = true;
        }

    }
};