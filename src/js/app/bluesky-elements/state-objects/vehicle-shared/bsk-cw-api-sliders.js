import noUiSlider from "nouislider";
import anime from "animejs";

export const bskCwApiSliders = {
    pulse: false,
    handleSize: "medium",
    financeData: {},
    annualMileageHandle: 0,
    depositHandle: 0,
    termHandle: 0,
    init(el) {
        //
        this.populateComponentDataFromApiData();
        this.createAllRangeSliders();
        //
        const prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_beginRequest((sender, args) => {
            const self = this;
            const postBackElement = args.get_postBackElement();
            if (postBackElement.name === "financeType") {
                this.pulse = true;
                const newPrm = Sys.WebForms.PageRequestManager.getInstance();
                function pageLoadedHandler() {
                    self.tearDownAndReInitSliders(postBackElement.value);
                    newPrm.remove_pageLoaded(pageLoadedHandler);
                }
                newPrm.add_pageLoaded(pageLoadedHandler);
            }
        });
        prm.add_pageLoaded(() => this.populateComponentDataFromApiData());
    },
    tearDownAndReInitSliders(financeType) {
        const financeOptions = ["annualMileage", "deposit", "term"];
        if (financeType == "HP") financeOptions.splice(0, 1);

        for (const option of financeOptions) {
            const slider = this.$refs[option];
            if (slider.noUiSlider) {
                slider.noUiSlider.updateOptions(
                    this.returnSliderOptions(slider),
                    true
                );
            } else {
                this.createRangerSlider(slider);
            }
        }

        this.pulse = false;
    },
    createAllRangeSliders(financeType = "PCP") {
        const financeOptions = ["annualMileage", "deposit", "term"];
        if (financeType == "HP") financeOptions.splice(0, 1);

        for (const option of financeOptions) {
            this.createRangerSlider(this.$refs[option]);
        }
    },
    createRangerSlider(element) {
        const sliderOptions = this.returnSliderOptions(element);
        if (!sliderOptions) return;
        const rangeSliderInstance = noUiSlider.create(element, sliderOptions);
        this.updateRangeSliderValue(
            rangeSliderInstance,
            [sliderOptions.start],
            0
        );
        rangeSliderInstance.on("update", (values, handle) => {
            this.updateRangeSliderValue(
                rangeSliderInstance,
                values, 
                handle
            );
        });
        rangeSliderInstance.on("change", (values, handle) => {
            this.updateFinanceValue(
                `#${element.dataset.rangeType}`,
                values, 
                handle
            );
        });
    },
    returnSliderOptions(element) {
        const fieldIdFromDataAttribute = element.dataset.rangeType;
        const matchingHiddenInputField = document.querySelector(
            `#${fieldIdFromDataAttribute}`
        );
        if (!matchingHiddenInputField) {
            return;
        }

        const initiallySelectedOption =
            matchingHiddenInputField.querySelector("option[selected]");

        const matchingHiddenInputFieldOptionValues = [
            ...matchingHiddenInputField.querySelectorAll(`option`),
        ].map((option) => option.value);

        const options = {
            min: Number(matchingHiddenInputFieldOptionValues[0]),
            max: Number(
                matchingHiddenInputFieldOptionValues[
                    matchingHiddenInputFieldOptionValues.length - 1
                ]
            ),
            step: Number(
                matchingHiddenInputFieldOptionValues[1] -
                    matchingHiddenInputFieldOptionValues[0]
            ),
        };

        const sliderOptions = {
            start: initiallySelectedOption
                ? initiallySelectedOption.value
                : [options.min],
            connect: "lower",
            range: {
                min: options.min,
                max: options.max,
            },
            step: options.step,
        };

        return sliderOptions;
    },

    populateComponentDataFromApiData() {
        const financeDataScriptTag = document.querySelector(
            "#CWFinanceValuesAsJsonPanel #financeData"
        );
        const financeData = JSON.parse(financeDataScriptTag.textContent);
        for (const key in financeData) {
            this.financeData[key] = financeData[key];
            window.store.cw[key] = financeData[key];
        }
        this.pulse = false;
    },
    updateRangeSliderValue(rangeSliderInstance, values, handle) {
        this.pulse = true;
        const val = Number(String(values[handle]).replace(".00", ""));
        const dataAttr = rangeSliderInstance.target.dataset.rangeType;
        const handleProperty = `${dataAttr}Handle`;

        anime({
            targets: this,
            [handleProperty]: val,
            easing: "linear",
            duration: handleProperty === "termHandle" ? 0 : 300,
            round: 1,
        });
    },
    updateFinanceValue(selector, values, handle) {
        const matchingHiddenInputField = document.querySelector(selector);
        if (!matchingHiddenInputField) return;
        const val = Number(String(values[handle]).replace(".00", ""));

        const optionToUse = matchingHiddenInputField.querySelector(
            `option[value="${val}"]`
        );
        const indexOfOption = [
            ...matchingHiddenInputField.querySelectorAll("option"),
        ].indexOf(optionToUse);
        matchingHiddenInputField.value = val;
        matchingHiddenInputField[0].selectedIndex = indexOfOption;
        matchingHiddenInputField.dispatchEvent(new Event("change"));
    },
};

setTimeout(function() {
    $("#quote-action-buttons").appendTo($("#range-sliders")); 
  }, 500);
