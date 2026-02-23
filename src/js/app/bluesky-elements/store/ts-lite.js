export const tsl = {
    title: 'Search',
    apiurl: '/search',
    apirooturl: 'https://hsearchapi.cogplatform.co.uk/api/v1',
    webid: '784',
    busy: true,
    apiQuery: '',
    staticQuery: '',
    totalVehicles: 0,
    searchPage: '/search/',
    searchQuery: '',
    keywordText: '',
    config: '',
    filters: [],
    activeFilters: [],
    error: false,

    // has it beeen initialised
    initialised: false,

    updateApiData(data) {

        store.tsl.totalVehicles = data.totalVehicles;
        store.tsl.config = data.config;
        store.tsl.filters = data.filters;
        store.tsl.searchQuery = data.query;

    },

    checkQueryParams(query, staticQuery) {

        const params = new URLSearchParams(query);
        const staticParams = new URLSearchParams(staticQuery);
    
        for (const [key, value] of staticParams.entries()) {
            if (params.has(key)) {
                const existingValues = params.get(key).split(',');
                const newValues = value.split(',');
                const combinedValues = Array.from(new Set([...existingValues, ...newValues]));
                params.set(key, combinedValues.join(','));
            } else {
                params.set(key, value);
            }
        }

        if (params.toString() === '') {
            return '';
        }

        store.tsl.searchQuery = `?${decodeURIComponent(params.toString())}`;
    
        return store.tsl.searchQuery;
    },

    combineQueryParams(key, value) {
        const params = new URLSearchParams(store.tsl.searchQuery);

        // if the value for a key is empty, remove the key#
        if (value === '') {
            params.delete(key);
        } else {
            params.set(key, value);
        }

        if (params.toString() === '') {
            store.tsl.searchQuery = '';
            return store.tsl.searchQuery;
        } 

        store.tsl.searchQuery = `?${decodeURIComponent(params.toString())}`;
        return store.tsl.searchQuery;
        
    },

    getstaticQueryValues() {
        if (store.tsl.staticQuery === '') {
            return '';
        }
        const staticParams = new URLSearchParams(store.tsl.staticQuery);
        let staticValues = '';
        for (const [key, value] of staticParams.entries()) {
            staticValues += `${value} `;
        }
        return staticValues;
    },

    debouncedTextSearch: debounce(function(textQuery) {
        store.tsl.textSearch(textQuery);
    }, 1000),

    handleSubmit() {
        if (store.tsl.busy) {
            return;
        }
        window.location.href = `${store.tsl.searchPage}${store.tsl.searchQuery}`;
    },

    triggerTinySearch() {
        if (!store.tsl.initialised) {
            store.tsl.initializeLite();
        }
    },

    async initializeLite() {

        try {
            const response = await fetch(`${store.tsl.apirooturl}/search/initialise`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    websiteId: store.tsl.webid,
                    searchUrl: store.tsl.apiurl,
                    query: store.tsl.checkQueryParams(store.tsl.apiQuery, store.tsl.staticQuery),
                    location: {
                        postcode: store.tsl.postCode,
                        longitude: store.tsl.longitude,
                        latitude: store.tsl.latitude
                    }
                })
            });
            const data = await response.json();
            store.tsl.updateApiData(data);
            store.tsl.busy = false;
            store.tsl.initialised = true;
            
        } catch (error) {
            console.error('Error during search request:', error);
        }
    },

    async textSearch(textQuery) {

        store.tsl.keywordText = textQuery;

        try {
            const response = await fetch(`${store.tsl.apirooturl}/search/text`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.tsl.config,
                    lastQuery: store.tsl.checkQueryParams(store.tsl.apiQuery, store.tsl.staticQuery),
                    location: {
                        postcode: store.tsl.postCode,
                        longitude: store.tsl.longitude,
                        latitude: store.tsl.latitude
                    },
                    value: store.tsl.keywordText + ' ' + store.tsl.getstaticQueryValues()
                })
            });
            const data = await response.json();     

            if (store.tsl.keywordText === '' || store.tsl.keywordText === null || store.tsl.keywordText === undefined) {
                store.tsl.error = false;
            } else {
                if (data.totalVehicles == store.tsl.totalVehicles || data.totalVehicles == 0) {
                    store.tsl.error = true;
                } else {
                    store.tsl.error = false;
                }
            }

            store.tsl.updateApiData(data);
            store.tsl.checkQueryParams(data.query, store.tsl.staticQuery);

        } catch (error) {
            console.error('Error during text search request:', error);
        }
    }, 

};

function debounce(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}