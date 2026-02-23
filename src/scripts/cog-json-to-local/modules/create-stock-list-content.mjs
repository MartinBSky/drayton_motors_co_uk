import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';
import { writeFileToPath } from './write-file-to-path.mjs';

async function createStockListContent() {

    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.stock.list,
        paramValue: null
    });

    writeFileToPath({
        dataToWrite: dataFromEndpoint,
        stringToBeConvertedIntoFileName: "stock-list",
        relFilePathNotIncFileName: `./src/scripts/cog-json-to-local/content/stock-list/`
    })
}

export { createStockListContent };