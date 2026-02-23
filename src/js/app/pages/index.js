function loadPageScripts() {
    const pageType = window.bsk.pageType;

    switch (pageType) {
        case "Dealership Details":
            import(
                /* webpackChunkName: "dealership-details" */ "./dealership-details"
            );
            break;
        case "Find Us":
            import(/* webpackChunkName: "find-us" */ "./find-us");
            break;
        case "Service Booking - Step 1":
            import(
                /* webpackChunkName: "service-booking" */ "./service-booking"
            );
            break;
        case "Service Booking - Step 2":
            import(
                /* webpackChunkName: "service-booking" */ "./service-booking"
            );
            break;
        case "Used Car Results":
            import(
                /* webpackChunkName: "used-car-results" */ "./_used-car-results"
            );
            break;
        case "Advanced Search":
            import(
                /* webpackChunkName: "used-car-search" */ "./_used-car-search"
            );
            break;
        case "Contact Us":
            import(/* webpackChunkName: "contact" */ "./_contact");
            break;  
        case "Error":
            import(/* webpackChunkName: "contact" */ "./_error");
            break;
        case "Error - 404":
            import(/* webpackChunkName: "contact" */ "./_error");
            break;
        case "Error - 500":
            import(/* webpackChunkName: "contact" */ "./_error");
            break;
        default:
            console.log(
                `No specific script to load for page type: ${pageType}`
            );
    }
}

// Call this function when the page loads
loadPageScripts();
