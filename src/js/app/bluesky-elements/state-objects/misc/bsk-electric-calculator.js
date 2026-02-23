export const bskElectricCalculator = {
    debug: false,
    isBusy: false,
    progress: 12.5,
    step1: true,
    step2: false,
    step3: false,
    step4: false,
    resultsStep: false,
    isCarPage: false,
    electricUrl: "/electric-cars/",
    electricEnquiry: "/contact-us/?Enquiry_Type=Electric Enquiry",
    hybridUrl: "/hybrid-stock/",
    hybridEnquiry: "/contact-us/?Enquiry_Type=Test Drive Request",
    generalEnquiry: "/contact-us/?Enquiry_Type=General Enquiry",
    chargeRange: 180,
    sliderRange: 180,
    annualMileage: 0,
    commonMileage: 0,
    commonFrequency: 0,
    commonTotalMileage: 0,
    longestMileage: 0,
    longestFrequency: 0,
    longestTotalMileage: 0,
    unknownMileagePercent: 0,
    commonMileagePercent: 0,
    longestMileagePercent: 0,
    totalMileage: 0,
    resultAnswer: [],
    regularScore: 0,
    longestScore: 0,
    unknownScore: 0,
    score: 0,

    init(el) {
      this.debugLog();
    },

    debugLog() {
      if (this.debug) {
        console.table({
          "common Mileage Percent": `${this.commonMileagePercent}%`,
          "longest Mileage Percent": `${this.longestMileagePercent}%`,
          "unknown Mileage Percent": `${this.unknownMileagePercent}%`,
          "annual Mileage": this.annualMileage,
          "Common Mileage": this.commonMileage,
          "Longest Mileage": this.longestMileage,
          "Total Mileage": this.totalMileage,
          "resultAnswer": this.resultAnswer,
          "score": this.score,
          "regularScore": this.regularScore,
          "longestScore": this.longestScore,
          "unknownScore": this.unknownScore,
          "electricUrl": this.electricUrl,
          "electricEnquiry": this.electricEnquiry,
          "hybridUrl": this.hybridUrl,
          "hybridEnquiry": this.hybridEnquiry,
          "generalEnquiry": this.generalEnquiry
        });
      }
    },

    updateStep(step) {
        // toggle the steps based on the step passed in
        this.step1 = false;
        this.step2 = false;
        this.step3 = false;
        this.step4 = false;
        this.resultsStep = false;
        // set the step to true
        this[step] = true;

        this.isBusy = true;
        setTimeout(() => {
            this.isBusy = false;
        }, 500);
    },

    calculateCommonMileagePercentages() {
        this.commonMileagePercent = +((this.commonMileage * this.commonFrequency) / this.annualMileage).toFixed(2);
    },

    calculateLongestMileagePercentages() {
        this.longestMileagePercent = +((this.longestMileage * this.longestFrequency) / this.annualMileage).toFixed(2);
    },

    calculateUnknownMileagePercent() {
        this.unknownMileagePercent = +(1 -(this.commonMileagePercent + this.longestMileagePercent)).toFixed(2);
    },
  
    handleMileageInput(event) {
        this.annualMileage = event.target.value;
    },

    handleCommonMileageInput(event) {
        this.commonMileage = event.target.value;
    },

    handleCommonFrequencyInput(event) {
        this.commonFrequency = event.target.value;
    },

    handleLongestMileageInput(event) {
        this.longestMileage = event.target.value;
    },

    handleLongestFrequencyInput(event) {
        this.longestFrequency = event.target.value;
    },

    handleSliderInput(event) {
        this.sliderRange = event.target.value;
    },

    setTotalMileage() {
        this.commonTotalMileage = this.commonMileage * this.commonFrequency;

        this.longestTotalMileage = this.longestMileage * this.longestFrequency;

        this.totalMileage = this.commonTotalMileage + this.longestTotalMileage;
    },

    getResult() {
        // check if common journey is longer than charge range
        if (
          Number(this.commonFrequency) <
          Number(this.chargeRange)
        ) {
          this.resultAnswer.push("Y");
        } else {
          this.resultAnswer.push("N");
        }
        // check if longest journey is longer than charge range
        if (
          Number(this.longestFrequency) <
          Number(this.chargeRange)
        ) {
          this.resultAnswer.push("Y");
        } else {
          this.resultAnswer.push("N");
        }
        // output workable value
        this.resultAnswer = this.resultAnswer.join("");
    },

    compareScore({ percentage, individualScore, isReverse = false }) {
        var individualScore = 0;
  
        // compare data against the table values to get a score
        if (percentage >= 0 && percentage <= 0.09) {
          isReverse ? (individualScore = 10) : (individualScore = 1);
        } else if (percentage >= 0.1 && percentage <= 0.19) {
          isReverse ? (individualScore = 9) : (individualScore = 2);
        } else if (percentage >= 0.2 && percentage <= 0.29) {
          isReverse ? (individualScore = 8) : (individualScore = 3);
        } else if (percentage >= 0.3 && percentage <= 0.39) {
          isReverse ? (individualScore = 7) : (individualScore = 4);
        } else if (percentage >= 0.4 && percentage <= 0.49) {
          isReverse ? (individualScore = 6) : (individualScore = 5);
        } else if (percentage >= 0.5 && percentage <= 0.59) {
          isReverse ? (individualScore = 5) : (individualScore = 6);
        } else if (percentage >= 0.6 && percentage <= 0.69) {
          isReverse ? (individualScore = 4) : (individualScore = 7);
        } else if (percentage >= 0.7 && percentage <= 0.79) {
          isReverse ? (individualScore = 3) : (individualScore = 8);
        } else if (percentage >= 0.8 && percentage <= 0.89) {
          isReverse ? (individualScore = 2) : (individualScore = 9);
        } else if (percentage >= 0.9 && percentage <= 0.99) {
          isReverse ? (individualScore = 1) : (individualScore = 10);
        }
  
        return individualScore;
    },

    calculateScores() {
        // calculate the individual scores
        this.regularScore = this.compareScore({
          percentage: this.commonMileagePercent,
          individualScore: this.regularScore,
          isReverse: false,
        });
  
        this.longestScore = this.compareScore({
          percentage: this.longestMileagePercent,
          individualScore: this.longestScore,
          isReverse: true,
        });
  
        this.unknownScore = this.compareScore({
          percentage: this.unknownMileagePercent,
          individualScore: this.unknownScore,
          isReverse: false,
        });

        // set the score data value to the sum of all of them
        this.score = this.regularScore + this.longestScore + this.unknownScore;

    },

    nextStep2() {
        this.updateStep('step2');
        this.progress = 37.5;
        this.debugLog();
    },
    nextStep3() {
        this.updateStep('step3');
        this.calculateCommonMileagePercentages();
        this.setTotalMileage();
        this.progress = 62.5;
        this.debugLog();
    },
    nextStep4() {
        this.updateStep('step4');
        this.calculateLongestMileagePercentages();
        this.setTotalMileage();
        this.progress = 87.5;
        this.debugLog();
    },
    nextStepEnd() {
        this.updateStep('resultsStep');
        this.calculateUnknownMileagePercent();
        this.getResult();
        this.calculateScores();
        this.progress = 100;
        this.debugLog();
    },

  };
  