import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';
import { createNewCarManufacturerContent } from './create-new-car-manufacturer-content.mjs';

async function createNewCarSectionAndModelsContent() {

    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.cms.newCar.section,
        paramValue: null
    });

    writeFileToPath({
        dataToWrite: dataFromEndpoint,
        stringToBeConvertedIntoFileName: "section",
        relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/cms-new-car-section/`
    })

    const manufacturers = dataFromEndpoint.manufacturers.map(manufacturer => manufacturer.manufacturerTitle);

    for (const manufacturer of manufacturers) {
        await createNewCarManufacturerContent(manufacturer)
    }

}

export { createNewCarSectionAndModelsContent };