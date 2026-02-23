import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';

async function createDealershipContent(params) {

    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.dealerships.list,
        paramValue: null
    });

    writeFileToPath({
        dataToWrite: dataFromEndpoint,
        stringToBeConvertedIntoFileName: "dealerships-list",
        relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/dealerships-list/`
    })

}

export { createDealershipContent };