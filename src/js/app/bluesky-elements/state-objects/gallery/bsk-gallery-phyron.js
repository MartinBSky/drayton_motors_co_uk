import { standardInit } from "./standard-init.js";

export const bskGallery = {
    images: null,
    hasImages: true,
    imgCount: 0,
    thumbs: true,
    thumbsToShow: 4,
    cognoimageUrl:
        "https://bluesky.sirv.com/Websites/cog_boilerplate/images/noimage/cognoimage.png",
    videoUrl: null,
    stockId: null,
    dynamicVideoHeight: {
        height: "auto",
    },
    // Phyron properties
    usesPhyron: false,
    showPhyron: false,
    showPhyronThumb: false,
    phyronLoadHasBeenChecked: false,
    init(el) {
        //
        const self = this;
        this.setHasImages(el);
        //
        if (this.usesPhyron) {
            this.phyronPreSliderInit(el, self);
        } else {
            this.nonPhyronPreSliderInit(el, self);
        }
        //
        setTimeout(() => this.standardInit(el, self.thumbsToShow), 100);
        this.listenForVideoLaunch();
    },
    setHasImages(el) {
        const imgsArr = this.images.split(",");
        this.imgCount = imgsArr.length;
        //
        if (this.imgCount < 2 && imgsArr[0] == "~") {
            this.hasImages = false;
        }
    },
    phyronPreSliderInit(el, self) {
        const gallery = el.querySelector(".gallery");
        //
        $(gallery).on("init", function () {
            self.checkPhyronStateAndLoadOrRmFromSlick(el, self);
            setTimeout(() => self.getFirstSlideHeight(), 100);
            window.addEventListener("resize", self.getFirstSlideHeight);
        });
    },
    nonPhyronPreSliderInit(el, self) {
        setTimeout(() => self.getFirstSlideHeight(), 100);
        window.addEventListener("resize", self.getFirstSlideHeight);
    },
    waitForPhyronStateWindowProperty() {
        return new Promise((resolve) => {
            const checkProperty = setInterval(() => {
                if (window.phyronState !== undefined) {
                    clearInterval(checkProperty);
                    resolve(window.phyronState);
                }
            }, 100);
        });
    },
    async checkPhyronStateAndLoadOrRmFromSlick(el, self) {
        const phyronState = await this.waitForPhyronStateWindowProperty();
        const phyronSlotContent = document.querySelector(`[slot="phyron"]`);
        //
        if (phyronState && this.phyronLoadHasBeenChecked === false) {
            const { state } = phyronState;
            //
            this.phyronLoadHasBeenChecked = true;
            //
            if (state.trim() !== "video:missing" && this.showPhyron === false) {
                phyronSlotContent?.classList.add("img-slide");
                this.showPhyron = true;
                this.showPhyronThumb = true;
                setTimeout(() => self.refreshSlick(el));
            }
        }
    },
    standardInit,
    refreshSlick(el) {
        $(".gallery").slick("unslick");
        $(".gallery-thumbs:not(.gallery-thumbs--fw)").slick("unslick");
        this.standardInit(el, this.thumbsToShow);
    },
    getFirstSlideHeight() {
        const firstSlideHeight =
            document.querySelector(".slick-slide").offsetHeight;
        this.dynamicVideoHeight.height = `${firstSlideHeight - 20}px`;
    },
    galleryClick(el) {
        $(".gallery--fw").slick("slickGoTo", el.dataset.imgIndex);
    },
    listenForVideoLaunch() {
        document.addEventListener("launch-video", () => {
            this.$refs["video-fancybox"].click();
        });
    },
};
