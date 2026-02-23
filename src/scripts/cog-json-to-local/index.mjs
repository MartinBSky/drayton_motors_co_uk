import { createPageFolderContentAndReturnSubPageUrls } from './modules/create-page-folder-content-and-return-sub-page-urls.mjs'
import { createPageContent } from './modules/create-page-content.mjs'
import { returnArrOfBannerFolderNames } from './modules/return-arr-of-banner-folder-names.mjs'
import { createBannerFolderContent } from './modules/create-banner-folder-content.mjs'
import { createNewCarFranchiseContent } from './modules/create-new-car-franchise-content.mjs'
import { createNewCarSectionAndModelsContent } from './modules/create-new-car-section-and-models-content.mjs'
import { createStockListContent } from './modules/create-stock-list-content.mjs'
import { createDealershipContent } from './modules/create-dealership-content.mjs'

// Function Calls : START

// Generate CMS Page Content
const arrayOfSubPageUrls = await createPageFolderContentAndReturnSubPageUrls()
await createPageContent(arrayOfSubPageUrls)

// Generate CMS Banner Folder Content
await createBannerFolderContent(await returnArrOfBannerFolderNames())

// Generate CMS New Car Content
await createNewCarFranchiseContent()
await createNewCarSectionAndModelsContent()

// Generate Stock Content
await createStockListContent()

// Generate Dealership Content
await createDealershipContent()

// Function Calls : END

