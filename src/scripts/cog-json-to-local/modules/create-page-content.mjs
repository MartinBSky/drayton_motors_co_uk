import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';

async function createPageContent(arrayOfSubPageObjs) {

    for (const subPage of arrayOfSubPageObjs) {

        if (!subPage.url.startsWith("/pages/")) {
            console.error("the url for this cms page has been overwritten, and will not return data from the endpoint", subPage.url, subPage.title);
            continue;
        }

        const dataFromEndpoint = await fetchAndReturnData({
            apiObj: api.cms.page,
            paramValue: subPage.url
        });

        // TO DO : Fix the folder name from array split as this doesn't cover nested dirs
        const parentFolderName = subPage.url.split("/")[2];
        const fileName = subPage.title.replace(/ /g, "-").toLowerCase();


        writeFileToPath({
            dataToWrite: dataFromEndpoint,
            stringToBeConvertedIntoFileName: fileName,
            relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-page/${parentFolderName}`
        })

    }

}

export { createPageContent };