export const bskElectricVehicleCalculator = {

    electricColor: '#0E5E38',
    sliderTrackColor: '#54D899',

    currentMPG: 40,

    fuelCostPetrol: 134,
    fuelCostDiesel: 143,

    fuelTypeActive: 'Petrol',
    compareVehicle: false,

    journeyCostPrice: 0,
    currentTotalCostPrice: 0,

    realElectricRange: {
        HighwayCold: 0,
        HighwayMild: 0,
        HighwayWarm: 0,
        CityCold: 0,
        CityMild: 0,
        CityWarm: 0,
        CombinedCold: 0,
        CombinedMild: 0,
        CombinedWarm: 0
    },
    RealElectricRangeValue: '',

    pencePerMile: {
        HighwayColdDomesticCheap: 0,
        HighwayMildDomesticCheap: 0,
        HighwayWarmDomesticCheap: 0,
        CityColdDomesticCheap: 0,
        CityMildDomesticCheap: 0,
        CityWarmDomesticCheap: 0,
        CombinedColdDomesticCheap: 0,
        CombinedMildDomesticCheap: 0,
        CombinedWarmDomesticCheap: 0,
        HighwayColdDomesticStandard: 0,
        HighwayMildDomesticStandard: 0,
        HighwayWarmDomesticStandard: 0,
        CityColdDomesticStandard: 0,
        CityMildDomesticStandard: 0,
        CityWarmDomesticStandard: 0,
        CombinedColdDomesticStandard: 0,
        CombinedMildDomesticStandard: 0,
        CombinedWarmDomesticStandard: 0,
        HighwayColdPublicCharger: 0,
        HighwayMildPublicCharger: 0,
        HighwayWarmPublicCharger: 0,
        CityColdPublicCharger: 0,
        CityMildPublicCharger: 0,
        CityWarmPublicCharger: 0,
        CombinedColdPublicCharger: 0,
        CombinedMildPublicCharger: 0,
        CombinedWarmPublicCharger: 0
    },
    PencePerMileValue: '',

    drivingSelected: '',
    weatherSelected: '',

    chargerTypesJson: [],
    pluginVehicleGrant: '',
    p111dPriceFrom: '',
    batteryWarrantyYears: '',
    batteryWarrantyMileage: '',
    batteryOwnership: '',

    lowestChargeTime: 0,

    init(el) {
        this.realElectricRange = JSON.parse(this.realElectricRange);
        this.pencePerMile = JSON.parse(this.pencePerMile);
        if (this.chargerTypesJson != "~") {
            this.chargerTypesJson = JSON.parse(this.chargerTypesJson);
            this.findAndHighlightFastestCharger();
        }
        this.doCalculation();
        this.currentVehicleCalculation();

        const allRanges = document.querySelectorAll(".rangeField");

        allRanges.forEach(wrap => {
            const inputField = wrap.querySelector(".inputField");
            const range = wrap.querySelector(".range");
            const bubble = wrap.querySelector(".bubble");

            const prefix = bubble.dataset.prefix;
            const suffix = bubble.dataset.suffix;

            range.addEventListener("input", () => {
                inputField.value = range.value;
                this.setBubble(range, bubble, prefix, suffix);
            });

            inputField.addEventListener("input", () => {
                range.value = inputField.value; // Update range with input field value
                this.setBubble(range, bubble, prefix, suffix);
            });

            this.setBubble(range, bubble, prefix, suffix);
        });


    },

    debouncedJourney: debounce(function() {
        this.doCalculation();
        this.currentVehicleCalculation();
    }, 300),

    findAndHighlightFastestCharger() {
        if (!this.chargerTypesJson || this.chargerTypesJson.length === 0) return;

        let lowestDuration = Infinity;

        // Find the lowest DurationMinutes
        this.chargerTypesJson.forEach(charger => {
            if (charger.DurationMinutes < lowestDuration) {
                lowestDuration = charger.DurationMinutes;
            }
        });

        // Highlight the charger with the lowest DurationMinutes
        this.chargerTypesJson.forEach(charger => {
            charger.Highlight = charger.DurationMinutes === lowestDuration;
        });


        this.lowestChargeTime = lowestDuration;
    },


    doCalculation() {
        const journeyDistance = document.getElementById("journeyDistanceSlider").value;
        const chargerVal = document.querySelector('input[name="charger"]:checked').value;
        const drivingVal = document.querySelector('input[name="driving"]:checked').value;
        const weatherVal = document.querySelector('input[name="weather"]:checked').value;

        this.drivingSelected = drivingVal;
        this.weatherSelected = weatherVal;

        this.PencePerMileValue = `${this.pencePerMile[`${drivingVal}${weatherVal}${chargerVal}`]}`;
        this.RealElectricRangeValue = `${this.realElectricRange[`${drivingVal}${weatherVal}`]}`;

        const totalCost = journeyDistance * this.PencePerMileValue / 100; 
        this.journeyCostPrice = `${(totalCost).toFixed(2)}`;
    },

    currentVehicleCalculation() {
        const journeyDistance = document.getElementById("journeyDistanceSlider").value;
        const currentMPG = document.getElementById("currentVehicleMPGSlider").value;
        const currentFuelType = document.querySelector('input[name="currentFuel"]:checked').value;
        const currentcostPerMile = currentMPG / 4.546; // Convert MPG to miles per litre

        const currentPetrolSlider = document.getElementById("currentVehiclePetrolSlider").value;
        const currentDieselSlider = document.getElementById("currentVehicleDieselSlider").value;

        let currentFuelCost = currentPetrolSlider;
        if (currentFuelType === 'Diesel') {
            currentFuelCost = currentDieselSlider;
        }

        const currentcostPerMileInPence = (currentFuelCost / 100) / currentcostPerMile; // Convert cost to pence per mile
        const currentTotalCost = currentcostPerMileInPence * journeyDistance; // Total cost

        this.currentTotalCostPrice = `${(currentTotalCost).toFixed(2)}`;
    },

    setBubble(range, bubble, prefix, suffix) {
        let val = range.value;
        const min = range.min ? range.min : 0;
        const max = range.max ? range.max : 100;
        const newVal = Number(((val - min) * 100) / (max - min));

        const prefixValue = prefix || '';
        const suffixValue = suffix || '';

        bubble.innerHTML = prefixValue + val + suffixValue;

        // Sorta magic numbers based on size of the native UI thumb
        bubble.style.left = `calc(${newVal}% + (${8 - newVal * 0.15}px))`;
        range.style.background = `linear-gradient(90deg, var(--slider-track) ${newVal}%, var(--bs-gray-300) ${newVal}%)`;

    },

};

function debounce(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}