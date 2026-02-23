export const bskReadMore = {
    showFullText: true,
    maxHeight: 250,
    btnClass: 'btn-link',
    iconColor: 'text-primary',
    //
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

        const cssVars = {
            initialHeight: `--initial-height: ${this.targetElement.offsetHeight}px;`,
            croppedHeight: `--cropped-height: ${this.maxHeight}px;`
        }

        const cssVarsStr = `${cssVars.initialHeight};${cssVars.croppedHeight};`
        const targetInlineStyles = this.targetElement.getAttribute('style');
        const inlineStylesStr = targetInlineStyles ? `${targetInlineStyles};${cssVarsStr}` : `${cssVarsStr}`;

        this.targetElement.setAttribute('style', inlineStylesStr.replace(";;", ';'));
        this.targetElement.classList.add('bsk-read-more-target');

    },

    setupStaticBtnTextWidth(el) {

        this.$refs.btnText.style.width = `${this.$refs.btnText.offsetWidth}px`;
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