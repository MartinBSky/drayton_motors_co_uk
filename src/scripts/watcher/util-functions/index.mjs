import { defineAsGetter, defineAsSetter } from "./define-properties.mjs"
import { cmsVehicle } from "./cms-vehicle.mjs"

export const utils = {}
defineAsGetter(utils, 'cmsVehicle', cmsVehicle)

