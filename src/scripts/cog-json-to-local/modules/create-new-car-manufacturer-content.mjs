import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';
import { createNewCarModelContent } from './create-new-car-model-content.mjs';

async function createNewCarManufacturerContent(manufacturerParam) {

    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.cms.newCar.manufacturer,
        paramValue: manufacturerParam
    });

    writeFileToPath({
        dataToWrite: dataFromEndpoint,
        stringToBeConvertedIntoFileName: manufacturerParam,
        relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-new-car-manufacturer/`
    })

    const models = dataFromEndpoint.models.map(model => model);

    for (const model of models) {
        await createNewCarModelContent(model, manufacturerParam)
    }
}

export { createNewCarManufacturerContent };