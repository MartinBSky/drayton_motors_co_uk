function createCmsPageOverrideUrl(parentTitle, subPageTitle) {
    const parentTitleKebab = parentTitle.replace(/ /g, "-").toLowerCase()
    const subPageTitleKebab = subPageTitle.replace(/ /g, "-").toLowerCase()
    const overrideUrl = `/pages/${parentTitleKebab}/${subPageTitleKebab}/`
    return overrideUrl
}

export { createCmsPageOverrideUrl }