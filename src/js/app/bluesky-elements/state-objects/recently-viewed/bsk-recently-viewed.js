export const bskRecentlyViewed = {
    count: 0,
    init(el) {
        const recentlyViewedBg = el.querySelector(".recently-viewed-popup-bg");
        const recentlyViewedBtn = el.querySelector(".recently-viewed-popup__fixed-btn");
        const recentlyViewedCloseBtn = el.querySelector(".recently-viewed-popup__close-btn");
        recentlyViewedBtn.addEventListener("click", () => {
            el.classList.toggle("active")
        })
        recentlyViewedBg.addEventListener("click", () => {
            el.classList.remove("active")
        })
        recentlyViewedCloseBtn.addEventListener("click", () => {
            el.classList.remove("active")
        })
    },
};
