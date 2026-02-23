import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';
import { createCmsPageOverrideUrl } from './create-cms-page-override-url.mjs';

async function createPageFolderContentAndReturnSubPageUrls() {
    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.cms.pageFolderNames
    });
    const subPageUrls = []


    for (const pageFolderName of dataFromEndpoint) {

        const dataFromEndpoint = await fetchAndReturnData({
            apiObj: api.cms.pageFolder,
            paramValue: pageFolderName
        });

        writeFileToPath({
            dataToWrite: dataFromEndpoint,
            stringToBeConvertedIntoFileName: pageFolderName,
            relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-page-folder/`
        })

        dataFromEndpoint.subPages.forEach(subPage => {

            if (!subPage.title) {
                // console.error("this subpage is a sub-folder and will be missed\n\n", subPage)
                return
            }

            subPage.urlOverride = createCmsPageOverrideUrl(dataFromEndpoint.title, subPage.title)

            subPageUrls.push(subPage)

        })

    }

    return subPageUrls;
}

export { createPageFolderContentAndReturnSubPageUrls }