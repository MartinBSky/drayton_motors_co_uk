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
    this.el = el;

    // initial
    this.populateComponentDataFromApiData();
    this.createAllRangeSliders();

    // ✅ On full page refresh/load, always force PCP (so it doesn't "remember" HP)
    // This relies on the financeType inputs being present in the DOM.
    this.forceDefaultFinanceType("PCP");

    const prm = Sys.WebForms.PageRequestManager.getInstance();

    // If the finance type tab/radio triggers the postback, remember it
    prm.add_beginRequest((sender, args) => {
      const postBackElement = args.get_postBackElement();
      if (postBackElement && postBackElement.name === "financeType") {
        this._pendingFinanceType = postBackElement.value;
      }
    });

    // IMPORTANT: endRequest runs AFTER the UpdatePanel has replaced the DOM
    prm.add_endRequest(() => {
      // finance JSON often changes on tab change
      this.populateComponentDataFromApiData();

      // If finance type changed, your slider set might change (HP removes mileage)
      if (this._pendingFinanceType) {
        this.tearDownAndReInitSliders(this._pendingFinanceType);
        this._pendingFinanceType = null;
      }

      // Always resync slider handles + displayed values from the *new* selects
      this.syncAllSlidersFromSelects();
    });

    // First sync on load (after default finance type attempt)
    this.syncAllSlidersFromSelects();
  },

  /**
   * Force the financeType to a default on FULL PAGE load / refresh.
   * We avoid doing this in endRequest so user switching to HP still works normally.
   */
  forceDefaultFinanceType(defaultValue = "PCP") {
    try {
      const current = document.querySelector(
        'input[name="financeType"]:checked'
      )?.value;

      if (current === defaultValue) return;

      const target = document.querySelector(
        `input[name="financeType"][value="${defaultValue}"]`
      );

      if (!target) return;

      // Prefer click() because WebForms / CW often hooks AutoPostBack to click/change
      target.checked = true;
      target.click();
      target.dispatchEvent(new Event("change", { bubbles: true }));
    } catch {
      // fail silently (no financeType controls on page / timing)
    }
  },

  // -------------------------
  // Slider create/update
  // -------------------------
  tearDownAndReInitSliders(financeType) {
    const financeOptions = ["annualMileage", "deposit", "term"];
    if (financeType == "HP") financeOptions.splice(0, 1);

    for (const option of financeOptions) {
      const sliderEl = this.$refs?.[option];
      if (!sliderEl) continue;

      if (sliderEl.noUiSlider) {
        const opts = this.returnSliderOptions(sliderEl);
        if (!opts) continue;
        sliderEl.noUiSlider.updateOptions(opts, true);
      } else {
        this.createRangerSlider(sliderEl);
      }
    }
  },

  createAllRangeSliders(financeType = "PCP") {
    const financeOptions = ["annualMileage", "deposit", "term"];
    if (financeType == "HP") financeOptions.splice(0, 1);

    for (const option of financeOptions) {
      const el = this.$refs?.[option];
      if (el) this.createRangerSlider(el);
    }
  },

  createRangerSlider(element) {
    const sliderOptions = this.returnSliderOptions(element);
    if (!sliderOptions) return;

    // Avoid double init if called twice
    if (element.noUiSlider) return;

    const rangeSliderInstance = noUiSlider.create(element, sliderOptions);

    // set initial + push into select
    this.updateRangeSliderValue(
      rangeSliderInstance,
      `#${element.dataset.rangeType}`,
      [sliderOptions.start],
      0
    );

    rangeSliderInstance.on("change", (values, handle) => {
      this.updateRangeSliderValue(
        rangeSliderInstance,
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
    if (!matchingHiddenInputField) return;

    // more reliable than option[selected] after UpdatePanel
    const currentVal = matchingHiddenInputField.value;
    const initiallySelectedOption =
      matchingHiddenInputField.querySelector(`option[value="${currentVal}"]`) ||
      matchingHiddenInputField.querySelector("option[selected]");

    const optionValues = [...matchingHiddenInputField.querySelectorAll("option")]
      .map((o) => Number(o.value))
      .filter((v) => Number.isFinite(v))
      .sort((a, b) => a - b);

    if (!optionValues.length) return;

    const min = optionValues[0];
    const max = optionValues[optionValues.length - 1];
    const step = optionValues.length > 1 ? optionValues[1] - optionValues[0] : 1;

    let startVal = initiallySelectedOption
      ? Number(initiallySelectedOption.value)
      : min;

    if (!Number.isFinite(startVal)) startVal = min;
    if (startVal < min) startVal = min;
    if (startVal > max) startVal = max;

    return {
      start: [startVal],
      connect: "lower",
      range: { min, max },
      step,
    };
  },

  // -------------------------
  // Resync after ANY partial postback
  // -------------------------
  syncAllSlidersFromSelects() {
    const options = ["annualMileage", "deposit", "term"];

    for (const key of options) {
      const sliderEl = this.$refs?.[key];
      const selectEl = document.querySelector(`#${key}`);

      if (!sliderEl || !selectEl) continue;

      const opts = this.returnSliderOptions(sliderEl);
      if (!opts) continue;

      if (sliderEl.noUiSlider) {
        sliderEl.noUiSlider.updateOptions(opts, true);

        const v = Number(selectEl.value);
        if (Number.isFinite(v)) {
          sliderEl.noUiSlider.set(v);
          this.animateHandleValueFromSelect(key, v);
        }
      } else {
        this.createRangerSlider(sliderEl);
      }
    }
  },

  animateHandleValueFromSelect(rangeType, val) {
    const handleProperty = `${rangeType}Handle`;
    anime({
      targets: this,
      [handleProperty]: val,
      easing: "linear",
      duration: handleProperty === "termHandle" ? 0 : 300,
      round: 1,
    });
  },

  // -------------------------
  // Finance JSON
  // -------------------------
  populateComponentDataFromApiData() {
    const financeDataScriptTag = document.querySelector(
      "#CWFinanceValuesAsJsonPanel #financeData"
    );
    if (!financeDataScriptTag) return;

    const financeData = JSON.parse(financeDataScriptTag.textContent);
    for (const key in financeData) {
      this.financeData[key] = financeData[key];
      window.store.cw[key] = financeData[key];
    }
    this.pulse = false;
  },

  // -------------------------
  // Slider -> select
  // -------------------------
  updateRangeSliderValue(rangeSliderInstance, selector, values, handle) {
    this.pulse = true;

    const matchingHiddenInputField = document.querySelector(selector);
    if (!matchingHiddenInputField) return;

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

    const optionToUse = matchingHiddenInputField.querySelector(
      `option[value="${val}"]`
    );

    const allOptions = [...matchingHiddenInputField.querySelectorAll("option")];
    const indexOfOption = allOptions.indexOf(optionToUse);

    matchingHiddenInputField.value = String(val);
    if (indexOfOption >= 0) matchingHiddenInputField.selectedIndex = indexOfOption;

    matchingHiddenInputField.dispatchEvent(new Event("change"));
  },
};
