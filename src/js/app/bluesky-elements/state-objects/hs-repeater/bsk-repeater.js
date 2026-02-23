export const bskRepeater = {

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

    postCode: null,
    longitude: null,
    latitude: null,

    loadCount: 8,
    listGrid: 'grid',
    gridClass: '',
    listClass: '',
    repeaterId: '',
    itemClass: '',
    slider: false,

    previewData: {},
    previewModal: false,
    currentIndex: 0,

    init(el) {
        this.initializeRepeater();
    },


    async initializeRepeater() {
        try {
            const response = await fetch(`${this.apirooturl}/search/initialise`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    websiteId: this.webid,
                    searchUrl: this.apiurl,
                    query: this.checkQueryParams(this.apiQuery, this.staticQuery, `results=${this.loadCount}`),
                    location: {
                        postcode: this.postCode,
                        longitude: this.longitude,
                        latitude: this.latitude
                    }
                })
            });
            const data = await response.json();
            this.vehicles = data.vehicles;
            this.offers = data.offers;
            this.items = data.items;
            this.totalVehicles = data.totalVehicles;
            this.tags = data.tags;
            this.config = data.config;

            this.injectTemplate(this.items);

            this.busy = false;
            
        } catch (error) {
            console.error('Error during search request:', error);
        }
    },

    debouncedTextSearch: debounce(function(textQuery) {
        this.textSearch(textQuery);
    }, 1000),

    async textSearch(searchText) {
        try {
            
            this.busy = true;

            const response = await fetch(`${this.apirooturl}/search/text`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    config: this.config,
                    lastQuery: this.checkQueryParams(this.apiQuery, this.staticQuery, `results=${this.loadCount}`),
                    value: searchText,
                    location: {
                        postcode: this.postCode,
                        longitude: this.longitude,
                        latitude: this.latitude
                    }
                })
            });
            const data = await response.json();
            this.vehicles = data.vehicles;
            this.offers = data.offers;
            this.items = data.items;
            this.totalVehicles = data.totalVehicles;
            this.tags = data.tags;
            this.config = data.config;

            this.injectTemplate(this.items);

            this.busy = false;
            
        } catch (error) {
            console.error('Error during search request:', error);
        }
    },


    injectTemplate(items) {
        // Clear existing items before injecting new ones
        const repeaterElement = document.getElementById(this.repeaterId);
        if (repeaterElement) {
            repeaterElement.innerHTML = '';
        }

        items.forEach((item, index) => {
            const itemData = item.type === 0 ? this.vehicles[item.typeListPageIndex] : this.offers[item.typeListPageIndex];
            
            const vehicleElement = /*html*/ `
            <div class="${this.itemClass}">
                ${
                    `<button type="button"
                    class="btn btn-link p-0 mb-2"
                    @click="openPreview(${itemData.stock_ID})">
                        Quick View
                    </button>`
                }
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
                    </bsk-vehicle-card-img>
                    <bsk-vehicle-card-body >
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
            </div>
            `;

            const offerElement = /*html*/ `
            <div class="${this.itemClass}">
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
            </div>
            `;

            const itemElement = item.type === 0 ? vehicleElement : offerElement;

            // insert each vehicle element into the container
            const repeaterElement = document.getElementById(this.repeaterId);
            if (repeaterElement) {
                repeaterElement.insertAdjacentHTML('beforeend', itemElement);
            } else {
                console.error(`Repeater ID not set.`);
            }
        });
    },

    // load more by getting 24 more items and adding them to the existing items array, do this vanilla js no api call
    loadMore() {
        this.busy = true;
        const currentCount = this.items.length;
        const newCount = currentCount + this.loadCount;
        this.apiQuery = this.checkQueryParams(this.apiQuery, this.staticQuery, `results=${newCount}`);

        // simulate loading time
        setTimeout(() => {
            this.initializeRepeater();
        }, 1000);
    },

    checkQueryParams(query, staticQuery, resultsCount) {

        const params = new URLSearchParams(query);
        const staticParams = new URLSearchParams(staticQuery);
        const resultsParams = new URLSearchParams(resultsCount);
    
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

        for (const [key, value] of resultsParams.entries()) {
            params.set(key, value);
        }    

        if (params.toString() === '') {
            return '';
        }

        this.searchQuery = `?${decodeURIComponent(params.toString())}`;
    
        return this.searchQuery;
    },

    // preview needs moving to a store file
    openPreview(Id) {
        // open the preview modal

        const itemIndex = this.vehicles.findIndex(vehicle => vehicle.stock_ID === Id);
        this.currentIndex = itemIndex;
        const itemData = this.vehicles[itemIndex];

        this.previewData = itemData;
        
        //this.previewModal = true;
        //const dialog = document.getElementById('preview');
        //dialog.showModal();
        //document.body.classList.add('filter-open', this.filterSearch);
    },

    closePreview() {
        // close the preview modal
        //this.previewModal = false;
        //const dialog = document.getElementById('preview');
        //dialog.close();
        //document.body.classList.remove('filter-open', this.filterSearch);
        //clear the previewData
        this.previewData = {};
    },

    prevPreview() {
        // get the previous item in the shortlistData array
        const prevIndex = this.currentIndex === 0 ? this.vehicles.length - 1 : this.currentIndex - 1;
        // assign the previous item to previewData
        this.previewData = this.vehicles[prevIndex];
        // assign the previous index to currentIndex
        this.currentIndex = prevIndex;
    },

    nextPreview() {
        // get the next item in the shortlistData array
        const nextIndex = this.currentIndex === this.vehicles.length - 1 ? 0 : this.currentIndex + 1;
        // assign the next item to previewData
        this.previewData = this.vehicles[nextIndex];
        // assign the next index to currentIndex
        this.currentIndex = nextIndex;
    },

};

function debounce(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}