export const bskTinySearchFields = {

    name: '',
    labelOverride: '',
    count: true,
    label: true,
    
    init(el) {

    },

    pluralize(text) {
        if (text.slice(-1) === 's') {
            return text;
        }
        return text + 's';
    },

    async handleFilterChangeDropdown(name, value) {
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
        } catch (error) {
            console.error('Error during filter change', error);
        }

    },

    async handleFilterChangeMulti(name, value, checked) {

        let MultiEndpoint

        if (checked) {
            MultiEndpoint = 'remove';
        } else {
            MultiEndpoint = 'add';
        }

        try {
            const response = await fetch(`${store.ts.apirooturl}/search/filter/${MultiEndpoint}`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.ts.config,
                    lastQuery: store.ts.searchQuery,
                    location: {
                        postcode: store.ts.postCode,
                        longitude: store.ts.longitude,
                        latitude: store.ts.latitude
                    },
                    name: name,
                    value: value
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change', error);
        }

    },


};

    