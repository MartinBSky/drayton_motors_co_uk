const defineAsGetter = (obj, prop, getter) => Object.defineProperty(obj, prop, { get: getter })
const defineAsSetter = (obj, prop, setter) => Object.defineProperty(obj, prop, { set: setter })

export { defineAsGetter, defineAsSetter }