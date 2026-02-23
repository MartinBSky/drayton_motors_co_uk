import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';

async function createBannerFolderContent(arrOfBannerFolderNames) {

    for (const bannerFolderName of arrOfBannerFolderNames) {

        const dataFromEndpoint = await fetchAndReturnData({
            apiObj: api.cms.bannerFolder,
            paramValue: bannerFolderName
        });

        writeFileToPath({
            dataToWrite: dataFromEndpoint,
            stringToBeConvertedIntoFileName: bannerFolderName,
            relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-banner-folder/`
        })

    }

}

export { createBannerFolderContent };