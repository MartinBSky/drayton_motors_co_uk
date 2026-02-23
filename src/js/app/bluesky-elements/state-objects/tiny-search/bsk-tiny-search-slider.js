export const bskTinySearchSlider = {

    name: '',
    minRange: '0%',
    maxRange: '100%',

    init(el) {

    },
    
    updateSliderStyles(filter, value) {
        const min = filter.values[0].value;
        const max = filter.values[filter.values.length - 1].value;
        const percentage = ((value - min) / (max - min)) * 100;
  
        if (filter.type === 'minDropDown') {
            //update the minRange prop
            this.minRange = `${percentage}%`;
            // find the closest div with range-slider class and set the --start property to the parent component
            document.documentElement.style.setProperty('--start', `${percentage}%`);
        } else if (filter.type === 'maxDropDown') {
            this.maxRange = `${percentage}%`;
            // add style of --end to the parent component
            document.documentElement.style.setProperty('--stop', `${percentage}%`);
        }
    },

    async handleFilterChangeSlider(name, value) {
        try {
            const response = await fetch(`${store.ts.apirooturl}/search/search`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.ts.config,
                    lastQuery: store.ts.combineQueryParams(name, value),
                    location: {
                        postcode: store.ts.postCode,
                        longitude: store.ts.longitude,
                        latitude: store.ts.latitude
                    },
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);
            store.ts.combineQueryParams(name, value);

            this.updateSliderStyles(name, value);

        } catch (error) {
            console.error('Error during filter change', error);
        }

    },


};

    