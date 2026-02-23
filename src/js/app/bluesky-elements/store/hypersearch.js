export const hs = {
    
    title: 'Search',
    apiurl: '/search',
    apirooturl: 'https://hsearchapi.cogplatform.co.uk/api/v1',
    webid: '844',
    busy: true,
    apiQuery: '',
    staticQuery: '',
    totalVehicles: 0,
    searchPage: '/search/',
    searchQuery: '',
    items: [],
    vehicles: [],
    offers: [],
    tags: [],
    activeFilters: [],
    config: {},
    error: false,
    errorMessage: '',
    keywordText: '',

    loadCount: 8,
    listGrid: 'grid',
    repeaterId: 'hs-repeater',
    
    previewData: {},
    previewModal: false,
    currentIndex: 0,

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
    placeholder: 'Start typing to search...',
    textArray: 'Start your search..., Red Audi A3, White Ford Fiesta, Start your search...',
    typedText: ".typed-text",
    textArrayIndex: 0,
    charIndex: 0,

    advancedSearch: false,

    // Pagination
    pagination: {
        currentPage: 1,
        totalPages: 1,
        perPage: 12,
        firstResult: 0,
        lastResult: 0,
        totalResults: 0,
        pages: [],
    },
    loadingMore: false,

    updateApiData(data) {

        store.hs.totalVehicles = data.totalVehicles;
        store.hs.config = data.config;
        store.hs.items = data.items;
        store.hs.vehicles = data.vehicles;
        store.hs.offers = data.offers;
        store.hs.tags = data.tags;
        store.hs.activeFilters = store.hs.activeFilter(data.tags);
        store.hs.filters = data.filters;
        store.hs.searchQuery = data.query;
        store.hs.codeweaversWebsiteDefaults = data.codeweaversWebsiteDefaults;
        store.hs.postCode = data.location.postcode;
        store.hs.longitude = data.location.longitude;
        store.hs.latitude = data.location.latitude;

        store.hs.pagination.currentPage = data.page || 1;
        store.hs.pagination.totalPages = data.totalPages || 1;
        store.hs.pagination.perPage = data.resultsPerPage || 12;
        store.hs.pagination.firstResult = data.firstResult || 0;
        store.hs.pagination.lastResult = data.lastResult || 0;
        store.hs.pagination.totalResults = data.totalResults || 0;
        store.hs.pagination.pages = data.pages || [];

        store.hs.updateUrlQueryParams();

        store.hs.busy = false;
        
    },

    updateUrlQueryParams() {
        if (history.pushState) {
            const newurl = window.location.protocol + "//" + window.location.host + window.location.pathname + store.hs.searchQuery;
            window.history.pushState({path:newurl},'',newurl);
        }
    },

    checkQueryParams(query, staticQuery) {

        // Start with current URL query parameters
        const currentParams = new URLSearchParams(window.location.search);
        const params = new URLSearchParams(query);
        const staticParams = new URLSearchParams(staticQuery);
        
        // Merge current URL params with the provided query params
        for (const [key, value] of currentParams.entries()) {
            if (!params.has(key)) {
                params.set(key, value);
            }
        }
    
        // Then merge with static params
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

        store.hs.searchQuery = `?${decodeURIComponent(params.toString())}`;
    
        return store.hs.searchQuery;
    },

    combineQueryParams(key, value) {
        // If searchQuery is empty, start with current URL parameters
        let queryString = store.hs.searchQuery || window.location.search;
        const params = new URLSearchParams(queryString);

        // if the value for a key is empty, remove the key
        if (value === '') {
            params.delete(key);
        } else {
            params.set(key, value);
        }

        if (params.toString() === '') {
            store.hs.searchQuery = '';
            return store.hs.searchQuery;
        } 

        store.hs.searchQuery = `?${decodeURIComponent(params.toString())}`;
        return store.hs.searchQuery;
        
    },

    combineCodeweaversQueryParams(cwDefaults) {
        const params = new URLSearchParams(store.hs.searchQuery);
    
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
            store.hs.searchQuery = '';
        } else {
            store.hs.searchQuery = `?${decodeURIComponent(params.toString())}`;
        }
    
        return store.hs.searchQuery;
    },

    getstaticQueryValues() {
        if (store.hs.staticQuery === '') {
            return '';
        }
        const staticParams = new URLSearchParams(store.hs.staticQuery);
        let staticValues = '';
        for (const [key, value] of staticParams.entries()) {
            staticValues += `${value} `;
        }
        return staticValues;
    },

    activeFilter(tags) {
        if (tags.length === 0) {
            return;
        }
        
        let filterNames = [];

        tags.forEach(tag => {
            filterNames.push(tag.name);
        });

        return filterNames;
    },

    getFilter(filter) {
        // if matches any filter in store.hs.filters return the filter object
        const foundFilter = store.hs.filters.find(f => f.name === filter);
        if (foundFilter) {
            return foundFilter;
        } else {
            console.warn(`Filter ${filter} not found in store.hs.filters`);
            return null;
        }
        
    },

    // Type Search Text Animation Functions -- Start
    eraseWriter() {
      let typedText = document.querySelector(store.hs.typedText);
      
      if (store.hs.charIndex > 0) {
        typedText.placeholder = store.hs.textArray[store.hs.textArrayIndex].slice(0, store.hs.charIndex - 1);
        store.hs.charIndex--;
        setTimeout(store.hs.eraseWriter, 80);
      } else {
        store.hs.textArrayIndex++;
        if (store.hs.textArrayIndex > store.hs.textArray.length - 1) {
            store.hs.textArrayIndex = 0;
        }
        setTimeout(store.hs.typeWriter, 1000);
      }
    },
    
    typeWriter() {
      let typedText = document.querySelector(store.hs.typedText);
      
      if (!typedText) return;

      if (store.hs.charIndex <= store.hs.textArray[store.hs.textArrayIndex].length - 1) {
        typedText.placeholder += store.hs.textArray[store.hs.textArrayIndex].charAt(store.hs.charIndex);
        store.hs.charIndex++;
        setTimeout(store.hs.typeWriter, 120);
      } else {
        setTimeout(store.hs.eraseWriter, 1000);
      }
    },
    // Type Search Text Animation Functions -- End

    debouncedTextSearch: debounceSearch(function(textQuery) {
        store.hs.textSearch(textQuery);
    }, 1000),

    debouncedPostCodeSearch: debounceSearch(function(postCode) {
        store.hs.postCodeSearch(postCode);
    }, 1000),

    async initialize() {

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/initialise`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    websiteId: store.hs.webid,
                    searchUrl: store.hs.apiurl,
                    query: store.hs.checkQueryParams(store.hs.apiQuery, store.hs.staticQuery),
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    }
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);
            store.hs.injectTemplate(store.hs.items);
            store.hs.busy = false;
            
        } catch (error) {
            console.error('Error during search request:', error);
        }
        store.hs.textArray = store.hs.textArray.split(',');
        store.hs.typeWriter();
    },

    async clearFilter(name) {
        
        try {
            const response = await fetch(`${store.hs.apirooturl}/search/resetFilter`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    name: name,
                    value: ''
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change', error);
        }

    },

    async clearFilters(names) {
        
        const params = new URLSearchParams(store.hs.searchQuery);

        for (const name of names.split(',')) {
            params.delete(name);
        }

        store.hs.searchQuery = `?${decodeURIComponent(params.toString())}`;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/search`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change (price/finance)', error);
        }
    },

    async clearAll() {
        store.hs.busy = true;
        try {
            const response = await fetch(`${store.hs.apirooturl}/search/reset`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);

        } catch (error) {
            console.error('Error during filter change', error);
        }
    },

    async setFinance() {

        const financeQuery = `codeweaversDeposit=${store.hs.codeweaversWebsiteDefaults.deposit}&codeweaversFinanceType=${store.hs.codeweaversWebsiteDefaults.financeType}&codeweaversTerm=${store.hs.codeweaversWebsiteDefaults.term}`;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/search`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.combineCodeweaversQueryParams(financeQuery),
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);
            store.hs.activeBudget = false;

        } catch (error) {
            console.error('Error during filter change (price/finance)', error);
        }

    },

    async clearFinanceFilters() {
        const params = new URLSearchParams(store.hs.searchQuery);
        params.delete('minMonthlyPrice');
        params.delete('maxMonthlyPrice');
        params.delete('codeweaversTerm');
        params.delete('codeweaversDeposit');
        params.delete('codeweaversFinanceType');
        params.delete('codeweaversMileage');
        params.delete('minPrice');
        params.delete('maxPrice');

        store.hs.searchQuery = `?${decodeURIComponent(params.toString())}`;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/search`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);
            store.hs.activeBudget = true;

        } catch (error) {
            console.error('Error during filter change (price/finance)', error);
        }

    },

    async removeFilterValue(name, value, showAsPartialMatch) {
        store.hs.busy = true;
        
        try {
            const response = await fetch(`${store.hs.apirooturl}/search/filter/remove`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    name: name,
                    value: value
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);
            store.hs.checkQueryParams(data.query, store.hs.staticQuery);
            store.hs.injectTemplate(store.hs.items);

            // Update the search query to reflect the removed filter
            const params = new URLSearchParams(store.hs.searchQuery);
            if (params.has(name)) {
                const existingValues = params.get(name).split(',');
                const updatedValues = existingValues.filter(v => v !== value);
                console.log('Updated Values:', updatedValues);
                console.log('existing Values:', existingValues);
                if (updatedValues.length > 0) {
                    params.set(name, updatedValues.join(','));
                } else {
                    params.delete(name);
                }
                store.hs.searchQuery = params.toString() ? `?${decodeURIComponent(params.toString())}` : '';                
            }

        } catch (error) {
            console.error('Error during filter value removal:', error);
        }
    },

    async textSearch(textQuery) {

        store.hs.keywordText = textQuery;
        store.hs.busy = true;
        
        try {
            const response = await fetch(`${store.hs.apirooturl}/search/text`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.checkQueryParams(store.hs.apiQuery, store.hs.staticQuery),
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    value: store.hs.keywordText + ' ' + store.hs.getstaticQueryValues()
                })
            });
            const data = await response.json();

            if (store.hs.keywordText === '' || store.hs.keywordText === null || store.hs.keywordText === undefined) {
                store.hs.error = false;
            } else {
                if (data.totalVehicles == store.hs.totalVehicles || data.totalVehicles == 0) {
                    store.hs.error = true;
                } else {
                    store.hs.error = false;
                }
            }

            store.hs.updateApiData(data);
            store.hs.checkQueryParams(data.query, store.hs.staticQuery);
            store.hs.injectTemplate(store.hs.items);


        } catch (error) {
            console.error('Error during text search request:', error);
        } finally {
            store.hs.busy = false;
        }
    }, 

    async postCodeSearch(postCode) {

        store.hs.postCode = postCode;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/text`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.checkQueryParams(store.hs.apiQuery, store.hs.staticQuery),
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    value: store.hs.keywordText + ' ' + store.hs.getstaticQueryValues()
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);

            if (store.hs.postCode !== null && store.hs.postCode !== '') {
                localStorage.setItem('hypersearch-postcode', store.hs.postCode);
            } else {
                localStorage.removeItem('hypersearch-postcode');
                store.hs.postCode = null;
                store.hs.longitude = null;
                store.hs.latitude = null;
            }
        
        } catch (error) {
            console.error('Error during text search request:', error);
        }
    },
    
    async handleFilterRange(name, value) {
        try {
            const response = await fetch(`${store.hs.apirooturl}/search/search`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.combineQueryParams(name, value),
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                })
            });
            const data = await response.json();
            
            store.hs.updateApiData(data);
            store.hs.combineQueryParams(name, value);
            store.hs.busy = false;

        } catch (error) {
            console.error('Error during filter change', error);
        }

    },

    getPageRange(maxPages) {
        const current = store.hs.pagination.currentPage;
        const total = store.hs.pagination.totalPages;
        const half = Math.floor(maxPages / 2);

        let start = Math.max(1, current - half);
        let end = Math.min(total, start + maxPages - 1);

        if (end - start + 1 < maxPages) {
            start = Math.max(1, end - maxPages + 1);
        }

        const pages = [];
        for (let i = start; i <= end; i++) {
            pages.push(i);
        }
        return pages;
    },

    async goToPage(page) {
        if (page < 1 || page > store.hs.pagination.totalPages || page === store.hs.pagination.currentPage) return;

        store.hs.busy = true;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/results/page`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    value: parseInt(page)
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);
            store.hs.injectTemplate(store.hs.items);
            window.scrollTo({ top: 0, behavior: 'smooth' });

        } catch (error) {
            console.error('Error during page change:', error);
        }
    },

    async loadMore() {
        if (store.hs.pagination.currentPage >= store.hs.pagination.totalPages) return;

        store.hs.loadingMore = true;
        const nextPage = store.hs.pagination.currentPage + 1;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/results/page`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    value: parseInt(nextPage)
                })
            });
            const data = await response.json();

            store.hs.pagination.currentPage = data.page || nextPage;
            store.hs.pagination.totalPages = data.totalPages || store.hs.pagination.totalPages;
            store.hs.pagination.perPage = data.resultsPerPage || store.hs.pagination.perPage;
            store.hs.pagination.firstResult = data.firstResult || 0;
            store.hs.pagination.lastResult = data.lastResult || 0;
            store.hs.pagination.totalResults = data.totalResults || 0;
            store.hs.pagination.pages = data.pages || [];
            store.hs.config = data.config;
            store.hs.searchQuery = data.query;
            store.hs.tags = data.tags;
            store.hs.filters = data.filters;

            // Append new items to existing ones
            store.hs.vehicles = store.hs.vehicles.concat(data.vehicles);
            store.hs.offers = store.hs.offers.concat(data.offers);
            store.hs.items = store.hs.items.concat(data.items);

            store.hs.injectTemplate(data.items, true);
            store.hs.updateUrlQueryParams();

        } catch (error) {
            console.error('Error during load more:', error);
        } finally {
            store.hs.loadingMore = false;
        }
    },

    async setPerPage(perPage) {
        store.hs.busy = true;

        try {
            const response = await fetch(`${store.hs.apirooturl}/search/results/perpage`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: store.hs.config,
                    lastQuery: store.hs.searchQuery,
                    location: {
                        postcode: store.hs.postCode,
                        longitude: store.hs.longitude,
                        latitude: store.hs.latitude
                    },
                    value: parseInt(perPage)
                })
            });
            const data = await response.json();
            store.hs.updateApiData(data);
            store.hs.injectTemplate(store.hs.items);

        } catch (error) {
            console.error('Error during per page change:', error);
        }
    },

    getDynamicSashText(itemData) {
        let dynamicSashText = "";
        
        if (itemData.isReserved === "True" || itemData.isReserved === true) dynamicSashText = "Reserved";
        if (itemData.isSold === "True" || itemData.isSold === true) dynamicSashText = "Sold";
        if (itemData.isExDemoCar === "True" || itemData.isExDemoCar === true) dynamicSashText = "Ex-demo";
        if (itemData.managersSpecial === "True" || itemData.managersSpecial === true) dynamicSashText = "Managers Special";
        
        // Check if DiscountPrice is not equal to "~" (and also ignores blanks/whitespace)
        if (itemData.discountPrice && itemData.discountPrice.toString().trim() !== "~" && itemData.discountPrice.toString().trim() !== "") {
            dynamicSashText = "Reduced";
        }
        
        return dynamicSashText;
    },

    /* TO DO
    createVehicleCardData(itemData, index) {
        return {
            imgSrc: itemData.images ? `https://bluesky.cdn.imgeng.in/cogstock-images/${itemData.images[0]}` : '/cognoimage/noimage(300).jpg',
            imgsForCarousel: itemData.images ? [`https://bluesky.cdn.imgeng.in/cogstock-images/${itemData.images[0]}`, `https://bluesky.cdn.imgeng.in/cogstock-images/${itemData.images[1]}`, `https://bluesky.cdn.imgeng.in/cogstock-images/${itemData.images[2]}`, `https://bluesky.cdn.imgeng.in/cogstock-images/${itemData.images[3]}`, `https://bluesky.cdn.imgeng.in/cogstock-images/${itemData.images[4]}`] : ['/cognoimage/noimage(300).jpg'],
            regyear: itemData.regYear || '',
            manufacturer: itemData.manufacturer || '',
            model: itemData.model || '',
            version: itemData.version || '',
            price: itemData.price || '',
            stockid: itemData.stock_ID || '',
            monthly: itemData.monthlyPrice || '',
            url: itemData.cogUsedDetailsUrl || '',
            colour: itemData.colour || '',
            index: index + 1,
            imgCount: itemData.images ? itemData.images.length : 1,
            hasVideo: itemData.hasVideo || false
        };
    },

    generateVehicleCardDataScript(itemData, index) {
        const vehicleData = this.createVehicleCardData(itemData, index);
        return `<script type="application/json" id="vehicleCardData_${vehicleData.stockid}" class="d-none">${JSON.stringify(vehicleData)}</script>`;
    },*/

    injectTemplate(items, append = false) {
        // Clear existing items before injecting new ones (unless appending)
        const repeaterElement = document.getElementById(store.hs.repeaterId);
        if (repeaterElement && !append) {
            repeaterElement.innerHTML = '';
        }

        items.forEach((item, index) => {
            const itemData = item.type === 0 ? store.hs.vehicles[item.typeListPageIndex] : store.hs.offers[item.typeListPageIndex];

            /* TO DO
            const vehicleDataScript = item.type === 0 ? store.hs.generateVehicleCardDataScript(itemData, index) : '';
            */            

            const vehicleElement = /*html*/ `
                <bsk-vehicle-card theme="bp" id="car_${itemData.stock_ID}">

                    <bsk-vehicle-card-img
                    img-src="${itemData.images ? 'https://bluesky.cdn.imgeng.in/cogstock-images/' + itemData.images[0] : '/cognoimage/noimage(300).jpg'}"
                    regYear="${itemData.regYear}"
                    manufacturer="${itemData.manufacturer}"
                    model="${itemData.model}"
                    version="${itemData.version}"
                    stockId="${itemData.stock_ID}"
                    price="${itemData.price}"
                    >
                    <bsk-vehicle-card-sash text="${store.hs.getDynamicSashText(itemData)}"></bsk-vehicle-card-sash>
                    </bsk-vehicle-card-img>

                    <bsk-vehicle-card-body >

                        <bsk-shortlist-local-heart 
                        data="{'url' : '${itemData.cogUsedDetailsUrl}','manufacturer' : '${itemData.manufacturer}','model' : '${itemData.model}','version' : '${itemData.version}','reg' : '${itemData.regYear}','price' : '${itemData.price}','image' : '${itemData.images ? 'https://bluesky.cdn.imgeng.in/cogstock-images/' + itemData.images[0] : '/cognoimage/noimage(300).jpg'}','colour' : '${itemData.colour}','mileage' : '${itemData.mileage}','fuelType' : '${itemData.fuelType}','transmission' : '${itemData.transmission}','stockId' : '${itemData.stock_ID}'}" 
                        child-class="text-dark"
                        ></bsk-shortlist-local-heart>

                        <bsk-vehicle-card-titles 
                        manufacturer="${itemData.manufacturer}"
                        model="${itemData.model}"
                        version="${itemData.version}"
                        ></bsk-vehicle-card-titles>

                        <bsk-vehicle-card-pricing 
                        price="${itemData.price}"
                        monthly="${itemData.monthlyPrice}"
                        ></bsk-vehicle-card-pricing>

                        <bsk-vehicle-card-specs 
                        specs="${itemData.mileage} miles | ${itemData.fuelType} | ${itemData.transmission}">
                        </bsk-vehicle-card-specs>

                        <bsk-vehicle-card-actions 
                        url="${itemData.cogUsedDetailsUrl}"
                        regYear="${itemData.regYear}"
                        manufacturer="${itemData.manufacturer}"
                        model="${itemData.model}"
                        version="${itemData.version}"
                        stockId="${itemData.stock_ID}"
                        price="${itemData.price}"
                        ></bsk-vehicle-card-actions>
                    </bsk-vehicle-card-body>
                </bsk-vehicle-card>

            `;

            const offerElement = /*html*/ `

                <article class="card h-100">
                    <img 
                    src="${itemData.imageUrl ? itemData.imageUrl : '/cognoimage/noimage(300).jpg'}" 
                    data-src="${itemData.imageUrl ? itemData.imageUrl : '/cognoimage/noimage(300).jpg'}"
                    class="card-img-top lazyload" 
                    alt="${itemData.title}" 
                    width="300" />
                    <div class="card-body p-3 gap-3">
                        <h3>${itemData.title}</h3>
                        <p>${itemData.synopsis}</p>
                        <a href="${itemData.detailsPageUrl}" class="btn btn-primary w-100">View Offer</a>
                    </div>
                </article>

            `;

            const itemElement = item.type === 0 ? vehicleElement : offerElement;

            // insert each vehicle element into the container
            const repeaterElement = document.getElementById(store.hs.repeaterId);
            if (repeaterElement) {
                repeaterElement.insertAdjacentHTML('beforeend', itemElement);
            } else {
                console.error(`Repeater ID not set.`);
            }
        });
    },

};

function debounceSearch(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}