const api = {
    cms: {
        bannerFolderNames: {
            url: "/api/cms/banner-folder-names/default.aspx",
            tagType: "details",
            param: {
                key: null,
                required: false
            }
        },
        bannerFolder: {
            url: "/api/cms/banner-folder/default.aspx",
            tagType: "list",
            param: {
                key: "banner_folder",
                required: true
            }
        },
        page: {
            url: "/api/cms/page/default.aspx",
            tagType: "details",
            param: {
                key: "page_url",
                required: true
            }
        },
        pageFolder: {
            url: "/api/cms/page-folder/default.aspx",
            tagType: "details",
            param: {
                key: "page_folder",
                required: true
            }
        },
        pageFolderNames: {
            url: "/api/cms/page-folder-names/default.aspx",
            tagType: "details",
            param: {
                key: null,
                required: false
            }
        },
        newCar: {
            model: {
                url: "/api/cms/new-cars/model/",
                tagType: "details",
                param: {
                    key: "model_url",
                    required: true
                }
            },
            section: {
                url: "/api/cms/new-cars/section/default.aspx",
                tagType: "details",
                param: {
                    key: "manufacturers",
                    required: false
                }
            },
            franchises: {
                url: "/api/cms/new-cars/franchises/default.aspx",
                tagType: "list",
                param: {
                    key: null,
                    required: false
                }
            },
            manufacturer: {
                url: "/api/cms/new-cars/manufacturer/default.aspx",
                tagType: "details",
                param: {
                    key: "manufacturer",
                    required: true
                }
            },
        },
    },
    stock: {
        list: {
            url: "/api/stock/list/default.aspx",
            tagType: "list",
            param: {
                key: "cogstock_id",
                required: false
            }
        },
        details: {
            url: "/api/stock/details/default.aspx?stock_id=61897",
            tagType: "details",
            param: {
                key: "stock_id",
                required: true
            }
        }
    },
    dealerships: {
        list: {
            url: "/api/dealerships",
            param: {
                key: null,
                required: false
            }
        },
    }
}

export { api }