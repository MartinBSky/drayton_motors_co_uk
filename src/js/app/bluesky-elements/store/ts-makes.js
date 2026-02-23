export const tsm = {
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

    updateApiData(data) {

        store.tsm.totalVehicles = data.totalVehicles;
        store.tsm.config = data.config;
        store.tsm.filters = data.filters;
        store.tsm.searchQuery = data.query;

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

        store.tsm.searchQuery = `?${decodeURIComponent(params.toString())}`;
    
        return store.tsm.searchQuery;
    },

    combineQueryParams(key, value) {
        const params = new URLSearchParams(store.tsm.searchQuery);

        // if the value for a key is empty, remove the key#
        if (value === '') {
            params.delete(key);
        } else {
            params.set(key, value);
        }

        if (params.toString() === '') {
            store.tsm.searchQuery = '';
            return store.tsm.searchQuery;
        } 

        store.tsm.searchQuery = `?${decodeURIComponent(params.toString())}`;
        return store.tsm.searchQuery;
        
    },

    getstaticQueryValues() {
        if (store.tsm.staticQuery === '') {
            return '';
        }
        const staticParams = new URLSearchParams(store.tsm.staticQuery);
        let staticValues = '';
        for (const [key, value] of staticParams.entries()) {
            staticValues += `${value} `;
        }
        return staticValues;
    },
    
    async initializeMake() {

        try {
            const response = await fetch(`${store.tsm.apirooturl}/search/initialise`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    websiteId: store.tsm.webid,
                    searchUrl: store.tsm.apiurl,
                    query: store.tsm.checkQueryParams(store.tsm.apiQuery, store.tsm.staticQuery),
                    location: {
                        postcode: store.tsm.postCode,
                        longitude: store.tsm.longitude,
                        latitude: store.tsm.latitude
                    }
                })
            });
            const data = await response.json();
            store.tsm.updateApiData(data);
        
            // add a delay to initSlider to ensure the DOM is updated
            await new Promise(resolve => setTimeout(resolve, 100));
            store.tsm.initSlider();
            
            store.tsm.busy = false;

        } catch (error) {
            console.error('Error during search request:', error);
        }
    },

    linkBuilder(make) {
        const params = new URLSearchParams(store.tsm.searchQuery);
        params.set('manufacturer', make);
        return `${store.tsm.searchPage}?${decodeURIComponent(params.toString())}`;
    },

    initSlider() {
        $('.make-slider').slick({
            dots: false,
            arrows: false,
            infinite: true,
            slidesToShow: 2.5,
            slidesToScroll: 1,
            mobileFirst: true,
            lazyLoad: "ondemand",
            responsive: [
                {
                    breakpoint: 552,
                    settings: {
                        slidesToShow: 4.5,
                        slidesToScroll: 1,
                    },
                },                
                {
                    breakpoint: 768,
                    settings: {
                        slidesToShow: 6.5,
                        slidesToScroll: 1,
                    },
                },
                {
                    breakpoint: 1080,
                    settings: {
                        slidesToShow: 8.5,
                        slidesToScroll: 1,
                    },
                },
                {
                    breakpoint: 1200,
                    settings: {
                        slidesToShow: 10.5,
                        slidesToScroll: 1,
                    },
                },  
                {
                    breakpoint: 1450,
                    settings: {
                        slidesToShow: 12,
                        slidesToScroll: 1,
                    },
                },
            ],
        });
    }

};
