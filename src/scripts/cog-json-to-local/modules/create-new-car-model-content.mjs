import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';

async function createNewCarModelContent(modelParam, manufacturerParam) {

    const editedParm = modelParam.url.replace(/\/new-cars\//, "/")

    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.cms.newCar.model,
        paramValue: `/new-cars${editedParm}`
    });

    if (dataFromEndpoint.isRangePage === true) {

        const modelsWithinRange = dataFromEndpoint.modelsWithinRange.map(model => model);

        for (const model of modelsWithinRange) {
            await createNewCarModelContent(model, manufacturerParam)
        }

        return
    }

    writeFileToPath({
        dataToWrite: dataFromEndpoint,
        stringToBeConvertedIntoFileName: `${manufacturerParam} ${dataFromEndpoint.title}`,
        relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-new-car-model/`
    })
}

export { createNewCarModelContent };