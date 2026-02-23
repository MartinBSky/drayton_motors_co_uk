import { api } from './api.mjs';
import { fetchAndReturnData } from './fetch-and-return-data.mjs';

async function returnArrOfBannerFolderNames() {
    const dataFromEndpoint = await fetchAndReturnData({
        apiObj: api.cms.bannerFolderNames
    });
    return dataFromEndpoint;
}

export { returnArrOfBannerFolderNames };