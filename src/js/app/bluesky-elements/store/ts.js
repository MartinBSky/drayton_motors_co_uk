export const ts = {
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

    budgetOptions: ["minPrice", "maxPrice", "minMonthlyPrice", "maxMonthlyPrice", "codeweaversTerm", "codeweaversDeposit", "codeweaversFinanceType", "codeweaversMileage"],
    activeBudget: true,

    // Codeweavers Defaults
    codeweaversWebsiteDefaults: {
        websiteId: -1,
        stockAutoID: -1,
        monthlyPrice: -1,
        financeType: "",
        deposit: -1,
        annualMileage: -1,
        term: -1,
    },

    postCode: null,
    longitude: null,
    latitude: null,

    // Typewriter variables
    textArray: 'Red Audi A3, White Ford Fiesta, Start your search...',
    typedText: ".typed-text",
    textArrayIndex: 0,
    charIndex: 0,

    advancedSearch: false,

    updateApiData(data) {

        store.ts.totalVehicles = data.totalVehicles;
        store.ts.config = data.config;
        store.ts.filters = data.filters;
        store.ts.searchQuery = data.query;
        store.ts.codeweaversWebsiteDefaults = data.codeweaversWebsiteDefaults;
        store.ts.postCode = data.location.postcode;
        store.ts.longitude = data.location.longitude;
        store.ts.latitude = data.location.latitude;
        store.ts.activeFilters = store.ts.activeFilter(data.tags);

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

        store.ts.searchQuery = `?${decodeURIComponent(params.toString())}`;
    
        return store.ts.searchQuery;
    },

    combineQueryParams(key, value) {
        const params = new URLSearchParams(store.ts.searchQuery);

        // if the value for a key is empty, remove the key#
        if (value === '') {
            params.delete(key);
        } else {
            params.set(key, value);
        }

        if (params.toString() === '') {
            store.ts.searchQuery = '';
            return store.ts.searchQuery;
        } 

        store.ts.searchQuery = `?${decodeURIComponent(params.toString())}`;
        return store.ts.searchQuery;
        
    },

    combineCodeweaversQueryParams(cwDefaults) {
        const params = new URLSearchParams(store.ts.searchQuery);
    
        // merge codeweaversWebsiteDefaults with searchQuery
        const cwParams = new URLSearchParams(cwDefaults);
        for (const [key, value] of cwParams.entries()) {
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
            store.ts.searchQuery = '';
        } else {
            store.ts.searchQuery = `?${decodeURIComponent(params.toString())}`;
        }
    
        return store.ts.searchQuery;
    },

    async clearFilter(name) {
        
        try {
            const response = await fetch(`${store.ts.apirooturl}/search/resetFilter`, {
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
                    value: ''
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change', error);
        }

    },

    async clearFilters(names) {
        
        const params = new URLSearchParams(store.ts.searchQuery);

        for (const name of names.split(',')) {
            params.delete(name);
        }

        store.ts.searchQuery = `?${decodeURIComponent(params.toString())}`;

        try {
            const response = await fetch(`${store.ts.apirooturl}/search/search`, {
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
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change (price/finance)', error);
        }
    },

    async setFinance() {

        const financeQuery = `codeweaversDeposit=${store.ts.codeweaversWebsiteDefaults.deposit}&codeweaversFinanceType=${store.ts.codeweaversWebsiteDefaults.financeType}&codeweaversTerm=${store.ts.codeweaversWebsiteDefaults.term}`;

        try {
            const response = await fetch(`${store.ts.apirooturl}/search/search`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.ts.config,
                    lastQuery: store.ts.combineCodeweaversQueryParams(financeQuery),
                    location: {
                        postcode: store.ts.postCode,
                        longitude: store.ts.longitude,
                        latitude: store.ts.latitude
                    },
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);
            store.ts.activeBudget = false;

        } catch (error) {
            console.error('Error during filter change (price/finance)', error);
        }

    },

    async clearFinanceFilters() {
        const params = new URLSearchParams(store.ts.searchQuery);
        params.delete('minMonthlyPrice');
        params.delete('maxMonthlyPrice');
        params.delete('codeweaversTerm');
        params.delete('codeweaversDeposit');
        params.delete('codeweaversFinanceType');
        params.delete('codeweaversMileage');
        params.delete('minPrice');
        params.delete('maxPrice');

        store.ts.searchQuery = `?${decodeURIComponent(params.toString())}`;

        try {
            const response = await fetch(`${store.ts.apirooturl}/search/search`, {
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
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);
            store.ts.activeBudget = true;

        } catch (error) {
            console.error('Error during filter change (price/finance)', error);
        }

    },

    async clearAll() {
        try {
            const response = await fetch(`${store.ts.apirooturl}/search/reset`, {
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
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change', error);
        }
    },

    getstaticQueryValues() {
        if (store.ts.staticQuery === '') {
            return '';
        }
        const staticParams = new URLSearchParams(store.ts.staticQuery);
        let staticValues = '';
        for (const [key, value] of staticParams.entries()) {
            staticValues += `${value} `;
        }
        return staticValues;
    },

    debouncedTextSearch: debounce(function(textQuery) {
        store.ts.textSearch(textQuery);
    }, 1000),

    debouncedPostCodeSearch: debounce(function(postCode) {
        store.ts.postCodeSearch(postCode);
    }, 1000),

    handleSubmit() {
        if (store.ts.busy) {
            return;
        }
        window.location.href = `${store.ts.searchPage}${store.ts.searchQuery}`;
    },

    
    async initialize() {

        try {
            const response = await fetch(`${store.ts.apirooturl}/search/initialise`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    websiteId: store.ts.webid,
                    searchUrl: store.ts.apiurl,
                    query: store.ts.checkQueryParams(store.ts.apiQuery, store.ts.staticQuery),
                    location: {
                        postcode: store.ts.postCode,
                        longitude: store.ts.longitude,
                        latitude: store.ts.latitude
                    }
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);
            store.ts.busy = false;
            
        } catch (error) {
            console.error('Error during search request:', error);
        }
        store.ts.textArray = store.ts.textArray.split(',');
        store.ts.typeWriter();
    },

    activeFilter(tags) {
        if (tags.length === 0) {
            return [];
        }
        
        let filterNames = [];

        tags.forEach(tag => {
            filterNames.push(tag.name);
        });

        return filterNames;
    },

    getFilter(filter) {
        // if matches any filter in store.ts.filters return the filter object
        const foundFilter = store.ts.filters.find(f => f.name === filter);
        if (foundFilter) {
            return foundFilter;
        } else {
            console.warn(`Filter ${filter} not found in store.ts.filters`);
            return null;
        }
        
    },

    async textSearch(textQuery) {

        store.ts.keywordText = textQuery;
        
        try {
            const response = await fetch(`${store.ts.apirooturl}/search/text`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.ts.config,
                    lastQuery: store.ts.checkQueryParams(store.ts.apiQuery, store.ts.staticQuery),
                    location: {
                        postcode: store.ts.postCode,
                        longitude: store.ts.longitude,
                        latitude: store.ts.latitude
                    },
                    value: store.ts.keywordText + ' ' + store.ts.getstaticQueryValues()
                })
            });
            const data = await response.json();

            if (store.ts.keywordText === '' || store.ts.keywordText === null || store.ts.keywordText === undefined) {
                store.tsl.error = false;
            } else {
                if (data.totalVehicles == store.ts.totalVehicles || data.totalVehicles == 0) {
                    store.ts.error = true;
                } else {
                    store.ts.error = false;
                }
            }

            store.ts.updateApiData(data);
            store.ts.checkQueryParams(data.query, store.ts.staticQuery);

        } catch (error) {
            console.error('Error during text search request:', error);
        }
    }, 

    async postCodeSearch(postCode) {

        store.ts.postCode = postCode;

        try {
            const response = await fetch(`${store.ts.apirooturl}/search/text`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.ts.config,
                    lastQuery: store.ts.checkQueryParams(store.ts.apiQuery, store.ts.staticQuery),
                    location: {
                        postcode: store.ts.postCode,
                        longitude: store.ts.longitude,
                        latitude: store.ts.latitude
                    },
                    value: store.ts.keywordText + ' ' + store.ts.getstaticQueryValues()
                })
            });
            const data = await response.json();
            store.ts.updateApiData(data);

            if (store.ts.postCode !== null && store.ts.postCode !== '') {
                localStorage.setItem('hypersearch-postcode', store.ts.postCode);
            } else {
                localStorage.removeItem('hypersearch-postcode');
                store.ts.postCode = null;
                store.ts.longitude = null;
                store.ts.latitude = null;
            }
        
        } catch (error) {
            console.error('Error during text search request:', error);
        }
    },
    
    eraseWriter() {
      let typedText = document.querySelector(store.ts.typedText);
      
      if (store.ts.charIndex > 0) {
        typedText.placeholder = store.ts.textArray[store.ts.textArrayIndex].slice(0, store.ts.charIndex - 1);
        store.ts.charIndex--;
        setTimeout(store.ts.eraseWriter, 80);
      } else {
        store.ts.textArrayIndex++;
        if (store.ts.textArrayIndex > store.ts.textArray.length - 1) {
            store.ts.textArrayIndex = 0;
        }
        setTimeout(store.ts.typeWriter, 1000);
      }
    },
    
    typeWriter() {
      let typedText = document.querySelector(store.ts.typedText);

      if (store.ts.charIndex <= store.ts.textArray[store.ts.textArrayIndex].length - 1) {
        typedText.placeholder += store.ts.textArray[store.ts.textArrayIndex].charAt(store.ts.charIndex);
        store.ts.charIndex++;
        setTimeout(store.ts.typeWriter, 120);
      } else {
        setTimeout(store.ts.eraseWriter, 1000);
      }
    },


    async handleFilterRange(name, value) {
        try {
            if (name && value !== undefined) {
                store.ts.combineQueryParams(name, value);
            }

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
            store.ts.busy = false;
        } catch (error) {
            console.error('Error during filter change', error);
            store.ts.busy = false;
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