export const bskShortlist2 = {
    shortlistData: [],
    shortlistCount: 0,
    loading: true,
    row: null,
    tableOption: true,

    previewModal: false,
    previewData: {},
    currentIndex: 0,

    containerClass: 'container',
    primary: '#1C74C5',
    secondary: '#555555',
    stockUrl: '/used-cars/',

    filterSearch: false,
    podium: false,

    filteredData: [],
    podiumData: [],
    defaultFilteredData: [],

    sortOrder: {
        makeModelVersion: 'default', // Possible values: 'asc', 'desc', 'default'
        price: 'default', // Possible values: 'asc', 'desc', 'default'
        year: 'default', // Possible values: 'asc', 'desc', 'default'
        mileage: 'default', // Possible values: 'asc', 'desc', 'default'
        fuelType: 'default', // Possible values: 'asc', 'desc', 'default'
        transmission: 'default', // Possible values: 'asc', 'desc', 'default'
    },

    mounted() {
        // set css variable for shortlist-primary
        document.documentElement.style.setProperty('--shortlist-primary', this.primary);
        document.documentElement.style.setProperty('--shortlist-secondary', this.secondary);

        this.updateContent();
        this.dragAndDropSort();

        this.filteredData = this.shortlistData;

        this.defaultArray();

        // add podiumPlace to each item in filteredData
        this.filteredData.forEach((item, index) => {
            item.podiumPlace = '';
            item.show = true;
            return item;
        });

        // add the first 3 items in filteredData to podiumData
        this.podiumData = this.filteredData;

        this.podiumData[0].podiumPlace = 'gold';
        this.podiumData[1].podiumPlace = 'silver';
        this.podiumData[2].podiumPlace = 'bronze';

        if (window.location.search) {
            this.filterData();
        }

    },

    /* Sort by -- start */

    toggleSortOrderMakeModelVersion(field) {
        if (this.sortOrder[field] === 'default') {
            this.sortOrder[field] = 'asc';
            this.filteredData.sort((a, b) => (a.manufacturer + a.model + a.version ).localeCompare(b.manufacturer + b.model + b.version));
        } else if (this.sortOrder[field] === 'asc') {
            this.sortOrder[field] = 'desc';
            this.filteredData.sort((a, b) => (b.manufacturer + b.model + b.version ).localeCompare(a.manufacturer + a.model + a.version));
        } else if (this.sortOrder[field] === 'desc') {
            this.sortOrder[field] = 'default';
            this.resetSort(); // Implement a method to reset the sort order
        }
        this.resetSortOrder(field);
    },

    toggleSortNumber(field) {
        if (this.sortOrder[field] === 'default') {
            this.sortOrder[field] = 'asc';
            this.filteredData.sort((a, b) => this.convertPrice(a[field]) - this.convertPrice(b[field]));
        } else if (this.sortOrder[field] === 'asc') {
            this.sortOrder[field] = 'desc';
            this.filteredData.sort((a, b) => this.convertPrice(b[field]) - this.convertPrice(a[field]));
        } else if (this.sortOrder[field] === 'desc') {
            this.sortOrder[field] = 'default';
            this.resetSort(); // Implement a method to reset the sort order
        }
        this.resetSortOrder(field);
    },

    toggleSortString(field) {
        if (this.sortOrder[field] === 'default') {
            this.sortOrder[field] = 'asc';
            this.filteredData.sort((a, b) => a[field].localeCompare(b[field]));
        } else if (this.sortOrder[field] === 'asc') {
            this.sortOrder[field] = 'desc';
            this.filteredData.sort((a, b) => b[field].localeCompare(a[field]));
        } else if (this.sortOrder[field] === 'desc') {
            this.sortOrder[field] = 'default';
            this.resetSort(); // Implement a method to reset the sort order
        }

        this.resetSortOrder(field);
    },

    resetSort() {
        this.filteredData = [...this.defaultFilteredData];
    },

    resetSortOrder(field) {
        // loop through the sortOrder object and set all values to 'default' apart from the one passed in
        for (const key in this.sortOrder) {
            if (key !== field) {
                this.sortOrder[key] = 'default';
            }
        }
    },

    /* Sort by -- end */

    setPodiumPlace(item, place) {

       // if place is the same as item.podiumPlace, remove the podiumPlace
        if (item.podiumPlace === place) {
            item.podiumPlace = '';
            return;
        }

        // Clear the previous item's podiumPlace
        this.filteredData.forEach((i) => {
            if (i.podiumPlace === place) {
                i.podiumPlace = '';
            }
        });

        // Set the new podiumPlace
        item.podiumPlace = place;
    },

    clearPodiumPlace() {
        this.filteredData.forEach((item) => {
            item.podiumPlace = '';
        });
    },

    sortedPodiumData() {
        const order = { gold: 1, silver: 2, bronze: 3 };
        return this.podiumData
            .filter(item => item.podiumPlace !== '')
            .sort((a, b) => order[a.podiumPlace] - order[b.podiumPlace])
            .map(item => item.stockId)
            .join(", ");
    },

    defaultArray() {
        // Create an immutable copy of filteredData
        this.defaultFilteredData = Object.freeze([...this.filteredData]);
    },

    updateContent() {
        this.shortlistData = JSON.parse(sessionStorage.getItem('shortlist')) || [];
        this.shortlistCount = this.shortlistData.length;
    },
    
    saveShortlistData() {
        sessionStorage.setItem('shortlist', JSON.stringify(this.shortlistData));
    },

    rmFromShortlist(item, el) {
        store.sl.rmFromSummary(item, el);
        this.filteredData = this.filteredData.filter(i => i.stockId !== item.stockId);
        this.podiumData = this.podiumData.filter(i => i.stockId !== item.stockId);
        this.defaultArray();
        this.updateContent();
    },

    // function that takes in data finds something specific replaces it with new data and returns the new data
    replaceData(DataPoint, DataRemove, DataReplace) {
        if (DataPoint === undefined || DataPoint === null) {
            return;
        }
        if (DataPoint.indexOf(DataRemove) === -1) {
            return DataPoint;
        }
        return DataPoint.replace(DataRemove, DataReplace);
    },

    discountPrice(price, discount) {
        price = parseFloat(price.replace(/,/g, ""));
        discount = parseFloat(discount.replace(/,/g, ""));
        const discountPrice = (discount - price) / (price) * 100;
        return discountPrice.toFixed(2);
    },

    // converts price(string) to price(float)
    convertPrice(price) {
        return parseFloat(price.replace(/,/g, ""));
    },

    onTouchStart(e) {
        e.preventDefault(); // Prevent default touch behavior
        const touch = e.touches[0];
        const target = document.elementFromPoint(touch.clientX, touch.clientY);
        const row = target.closest('.draggable');
        if (row) {
            this.row = row;
            this.row.classList.add('dragging');
        }
    },

    onTouchEnter(e) {
        // adds dragging to only the row that is being dragged over in the touch event
        e.preventDefault(); // Prevent default touch behavior
        const touch = e.touches[0];
        const target = document.elementFromPoint(touch.clientX, touch.clientY);
        const dropRow = target.closest('.draggable:not(.dragging)');
        
        // Remove the dragover class from all rows
        const rows = document.querySelectorAll('.draggable');
        rows.forEach(row => row.classList.remove('dragover'));
        
        if (dropRow) {
            dropRow.classList.add('dragover');
        }
    },

    onTouchEnd(e) {
        e.preventDefault(); // Prevent default touch behavior
        const touch = e.changedTouches[0];
        const target = document.elementFromPoint(touch.clientX, touch.clientY);
        const dropRow = target.closest('.draggable:not(.dragging)');
        if (this.row && dropRow) {
            const dragIndex = this.filteredData.findIndex(item => item.stockId === this.row.dataset.stockid);
            const dropIndex = this.filteredData.findIndex(item => item.stockId === dropRow.dataset.stockid);
            const data = this.filteredData[dragIndex];
            const dropRowRect = dropRow.getBoundingClientRect();
            const dropPosition = touch.clientY - dropRowRect.top;
            // Reorder the data based on drop position
            if (dropIndex === 0) {
                this.filteredData.splice(dragIndex, 1);
                this.filteredData.unshift(data);
            } else if (dropIndex === this.filteredData.length - 1) {
                this.filteredData.splice(dragIndex, 1);
                this.filteredData.push(data);
            } else {
                if (dropPosition > dropRowRect.height / 2) {
                    this.filteredData.splice(dragIndex, 1);
                    this.filteredData.splice(dropIndex, 0, data);
                } else {
                    this.filteredData.splice(dragIndex, 1);
                    this.filteredData.splice(dropIndex - 1, 0, data);
                }
            }
            // Save and update the data
            this.saveShortlistData();
            this.defaultArray();
        }
        if (this.row) {
            this.row.classList.remove('dragging');
        }
        // clear and mention of over-top and over-bottom classes
        const rows = document.querySelectorAll('.draggable');
        rows.forEach(row => {
            row.classList.remove('dragover');
        });
        this.row = null;
    },

    onTouchOver(e) {
        e.preventDefault(); // Prevent default touch behavior
        const touch = e.touches[0];
        const target = document.elementFromPoint(touch.clientX, touch.clientY);
        const dropRow = target.closest('.draggable:not(.dragging)');
        if (dropRow) {
            dropRow.classList.add('dragover');
        }
    },

    dragAndDropSort() {
        const table = document.getElementsByClassName('shortlist-table')[0];
        let draggedRow = null;
    
        table.addEventListener('dragstart', (e) => {
            draggedRow = e.target;
            draggedRow.classList.add('dragging');
        });
    
        table.addEventListener('dragover', (e) => {
            e.preventDefault();
            // if dragged row is over the top half of the drop row, add the class 'over-top' to the drop row, if it is over the bottom half of the drop row, add the class 'over-bottom' to the drop row
            if (e.target.classList.contains('grab')) {
                const dropRow = e.target.closest('.draggable:not(.dragging)');
                const dropRowRect = dropRow.getBoundingClientRect();
                const dropPosition = e.clientY - dropRowRect.top;
                dropRow.classList.remove('over-top', 'over-bottom');
                if (dropPosition > dropRowRect.height / 2) {
                    dropRow.classList.add('over-bottom');
                } else {
                    dropRow.classList.add('over-top');
                }
            }
        });

        table.addEventListener('dragleave', (e) => {
            if (e.target.classList.contains('grab')) {
                const dropRow = e.target.closest('.draggable:not(.dragging)');
                dropRow.classList.remove('over-top', 'over-bottom');
            }
        });
    
        table.addEventListener('dragend', (e) => {
            const rows = document.querySelectorAll('.draggable');
            rows.forEach(row => {
                row.classList.remove('dragging', 'over-top', 'over-bottom');
            });
        });

        table.addEventListener('drop', (e) => {
            e.preventDefault();
            if (e.target.classList.contains('grab')) {
                const dropRow = e.target.closest('.draggable:not(.dragging)');
                // get the data-stockid of the dragged row and the drop row and insert the dragged row before the drop row if the dragged row is above the drop row and after the drop row if the dragged row is below the drop row
                if (draggedRow && dropRow) {
                    const dragIndex = this.filteredData.findIndex(item => item.stockId === draggedRow.dataset.stockid);
                    const dropIndex = this.filteredData.findIndex(item => item.stockId === dropRow.dataset.stockid);
                    const data = this.filteredData[dragIndex];

                    const dropRowRect = dropRow.getBoundingClientRect();
                    const dropPosition = e.clientY - dropRowRect.top;

                    // if the dragged over row is the first row, insert the dragged row at the top
                    if (dropIndex === 0) {
                        this.filteredData.splice(dragIndex, 1);
                        this.filteredData.unshift(data);
                    } else if (dropIndex === this.filteredData.length - 1) {
                        this.filteredData.splice(dragIndex, 1);
                        this.filteredData.push(data);
                    } else {


                        if (dropPosition > dropRowRect.height / 2) {
                            this.filteredData.splice(dragIndex, 1);
                            this.filteredData.splice(dropIndex, 0, data);
                        } else {
                            this.filteredData.splice(dragIndex, 1);
                            this.filteredData.splice(dropIndex - 1, 0, data);
                        }

                    }

                    this.saveShortlistData();
                    this.defaultArray();
                }

            }
        });
    },

    preview(item) {
        // assign the item data to previewData
        this.previewData = item;
        // display the preview modal
        //this.previewModal = true;
        const dialog = document.getElementById('preview');
        dialog.showModal();   

        // get the index of the item in the shortlistData array
        const index = this.filteredData.findIndex(i => i.stockId === item.stockId);
        // assign the index to the currentIndex
        this.currentIndex = index;

        document.body.classList.add('filter-open', this.filterSearch);
    },

    closePreview() {
        // close the preview modal
        //this.previewModal = false;
        const dialog = document.getElementById('preview');
        dialog.close();
        document.body.classList.remove('filter-open', this.filterSearch);
        //clear the previewData
        this.previewData = {};
    },

    prevPreview() {
        // get the previous item in the shortlistData array
        const prevIndex = this.currentIndex === 0 ? this.filteredData.length - 1 : this.currentIndex - 1;
        // assign the previous item to previewData
        this.previewData = this.filteredData[prevIndex];
        // assign the previous index to currentIndex
        this.currentIndex = prevIndex;
    },

    nextPreview() {
        // get the next item in the shortlistData array
        const nextIndex = this.currentIndex === this.filteredData.length - 1 ? 0 : this.currentIndex + 1;
        // assign the next item to previewData
        this.previewData = this.filteredData[nextIndex];
        // assign the next index to currentIndex
        this.currentIndex = nextIndex;
    },

    share() {
        const shareDialog = document.getElementById('share');
        shareDialog.showModal();   
        document.body.classList.add('filter-open', this.filterSearch);
    },

    closeShare() {
        const shareDialog = document.getElementById('share');
        shareDialog.close();
        document.body.classList.remove('filter-open', this.filterSearch);
    },

    filterToggle() {
        this.filterSearch = !this.filterSearch;
        document.body.classList.toggle('filter-open', this.filterSearch);
    },

    getDataPoint(filter) {
        const data = this.filteredData
            .filter(item => item.show) 
            .map(item => item[filter])
            .filter((value, index, self) => self.indexOf(value) === index);
        return data;
    },

    filterSelect(filter, value) {
        const query = window.location.search;
        const params = new URLSearchParams(query);
        
        if (value === "" || value === "-1") {
            // Remove the filter from the query string
            params.delete(filter);
            
            //console.log("removed filter", filter);
        } else if (value) {
            // Add or update the filter in the query string
            params.set(filter, value);
            //console.log("added filter", filter, value);
        }
    
        // Update the URL with the modified query string
        const newQueryString = params.toString();
        const newUrl = `${window.location.pathname}${newQueryString ? `?${newQueryString}` : ''}`;
        window.history.replaceState({}, '', newUrl);

        this.filterData();
    },

    isSelected(filter, value) {
        const query = window.location.search;
        const params = new URLSearchParams(query);
        return params.get(filter) === value;
    },

    filterClear() {
        const filterDropdowns = document.querySelectorAll('.filter-dropdown');
        filterDropdowns.forEach(dropdown => {
            dropdown.value = "-1";
        });
        this.shortlistData.forEach(item => {
            item.show = true; // show all items
        });

        window.history.pushState({}, '', window.location.pathname);
        
        this.filteredData = this.shortlistData;
        this.podiumData = this.filteredData;
    },

    filterData() {
        const query = window.location.search;
        const params = new URLSearchParams(query);
    
        this.filteredData.forEach(item => {
            item.show = true; // Reset the show property to true for all items
            for (const [key, value] of params) {
                if (item[key] !== value) {
                    item.show = false; // Set show to false if the item doesn't match the filter
                    break;
                }
            }
        });
    },
    
};
