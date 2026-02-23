export const bskReadMore = {
    is: null,
    showFullText: true,
    maxHeight: 250,
    btnClass: 'btn-link',
    iconColor: 'text-primary',
    lineClampLength: 3,
    target: '',
    targetElement: '',
    //
    init(el) {

        navigator.locks.request("read-more-lock", async (lock) => await this.setupTargetStyles());
        navigator.locks.request("read-more-lock", async (lock) => await this.triggerToggle());
        navigator.locks.request("read-more-lock", async (lock) => await this.setupStaticBtnTextWidth(el));
        window.addEventListener('resized', this.defaultToLessTextOnSmallScreens.bind(this));

    },

    setupTargetStyles() {

        this.targetElement = document.querySelector(`${this.target}`);

        if (!this.targetElement) {
            console.error(`bsk-read-more: Element with selector ${this.target} not found`);
            return;
        }

        const cssVarsStr = this.is === 'line-clamp'
            ? `--line-clamp: ${this.lineClampLength};`
            : `--initial-height: ${this.targetElement.offsetHeight}px;--cropped-height: ${this.maxHeight}px;`;

        const targetInlineStyles = this.targetElement.getAttribute('style');
        const inlineStylesStr = targetInlineStyles ? `${targetInlineStyles};${cssVarsStr}` : `${cssVarsStr}`;

        this.targetElement.setAttribute('style', inlineStylesStr.replace(";;", ';'));


        this.targetElement.classList.add('bsk-read-more-target');

        if (this.is === 'line-clamp') {
            this.targetElement.classList.add('clamped');
        }
    },

    setupStaticBtnTextWidth(el) {
        if (this.$refs && this.$refs.btnText) {
            this.$refs.btnText.style.width = `${this.$refs.btnText.offsetWidth}px`;
        }
    },


    triggerToggle() {
        this.showFullText = !this.showFullText;
        this.targetElement.classList.toggle('active');
    },

    defaultToLessTextOnSmallScreens() {
        if (window.innerWidth < 992 && this.showFullText) {
            this.triggerToggle()
        }
    }

};