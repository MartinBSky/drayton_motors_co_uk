import { vehicleCardDataGenerator } from './data-generator.js';
const baseProps = {
    imgSrc : null,
    regyear : null,
    manufacturer : null,
    model : null,
    version : null,
    price : null,
    stockid : null,
    monthly : null,
    url : null,
    index : null,
    imgCount : null,
    hasVideo : null,
    color : null,
    isListGrid() {
        return store.ucr.gridType === 'list'
    },
    vehicleCardDataGenerator,
}

export { baseProps }