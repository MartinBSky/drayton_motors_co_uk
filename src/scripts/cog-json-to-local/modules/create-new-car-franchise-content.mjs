import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';

async function createNewCarFranchiseContent() {
    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.cms.newCar.franchises,
        paramValue: null
    });

    writeFileToPath({
        dataToWrite: dataFromEndpoint,
        stringToBeConvertedIntoFileName: "franchises",
        relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-new-car-franchises/`
    })
}

export { createNewCarFranchiseContent };