import { nextTick } from "petite-vue";
import { standardInit } from "./standard-init.js";
import { fullWidthInit } from "./full-width-init.js";

export const bskGallery = {
    images: null,
    imagesArr: [],
    hasVideo: false,
    hasImages: true,
    imgCount: 0,
    thumbs: true,
    thumbsToShow: 10,
    currentSlide: 1,
    cognoimageUrl:
        "https://bluesky.sirv.com/Websites/cog_boilerplate/images/noimage/cognoimage.png",
    videoUrl: null,
    dynamicVideoHeight: {
        height: "auto",
    },
    galleryClick(el) {
        $(".gallery").slick("slickGoTo", el.dataset.imgIndex);
    },
    galleryExpand() {
        const currentSlide = this.$refs.gallery.querySelector("figure.slick-current a")

        if (currentSlide) {
            currentSlide.click();
        }
    },
    returnArr(str) {
        return str.split(",").map((img) => img.trim());
    },
    init(el) {
        const self = this;
        this.imgCount = this.images.split(",").length;

        if (this.imgCount < 2 && this.images.split(",")[0] == "~") {
            this.hasImages = false;
        }

        if (this.is === "full-width") {
            fullWidthInit(el);
        } else {

            $(el).on("init", function (event, slick) {
                setTimeout(() => self.getFirstSlideHeight(), 100);
                window.addEventListener("resize", self.getFirstSlideHeight);
            });
            standardInit(el, this.thumbsToShow);
        }
        this.listenForVideoLaunch();

        // on change of slide, update currentSlide

        $(el).on("afterChange", function (event, slick, currentSlide) {
            nextTick(() => {
                self.currentSlide = currentSlide + 1;
            });
        });
    },
    getFirstSlideHeight() {
        const firstSlideHeight =
            document.querySelector(".slick-slide")?.offsetHeight;
        if (!firstSlideHeight) return;
        this.dynamicVideoHeight.height = `${firstSlideHeight - 20}px`;
    },
    listenForVideoLaunch() {
        document.addEventListener("launch-video", () =>
            this.$refs["video-fancybox"].click()
        );
    },
};