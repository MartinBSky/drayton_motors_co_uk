import sh from "shelljs";
import beautify from "js-beautify";
const beautify_css = beautify.css;
const data = JSON.parse(sh.cat("./src/scripts/test-bs-vars/bsk-form-data-full.json"))[0]

overwriteSassMaps(data)

function overwriteSassMaps(data) {
    const sassMapNames = [
        'spacers',
        'section-spacers',
        'section-spacers-lg',
        //
        'headings-type-scale-lg',
        'headings-type-scale',
        //
        'display-type-scale',
        'display-type-scale-lg',
        //
        // 'type-margin-bottom',
        'headings-margin-bottom-scale',
        'headings-margin-bottom-scale-lg',
        //
        'display-margin-bottom-scale',
        'display-margin-bottom-scale-lg',
        //
        'headings-line-height-scale',
        'headings-line-height-scale-lg',
        //
        'display-line-height-scale',
        'display-line-height-scale-lg',
    ]

    sassMapNames.forEach((sassMapName) => updateSassMapsInCodebase(sassMapName, data))


    function updateSassMapsInCodebase(sassMapName, data) {
        const formData = returnMatchingFormData(sassMapName, data)
        if (!formData) {
            console.log(`No matching data found for ${sassMapName}`)
            return
            // sh.exit(1)
        }
        const sassMapString = sassMapStringConstructor(sassMapName, formData)
        writeSassMapStringToFile(sassMapName, sassMapString)
        console.log(sassMapString);
        // sh.ShellString(sassMapString).to(fullPath);
    }

    function writeSassMapStringToFile(sassMapName, sassMapString) {
        const basePath = './src/scss/app/custom-properties/maps/';
        const fullPath = `${basePath}_${sassMapName}.scss`;
        const fileExists = sh.test('-f', fullPath);
        if (!fileExists) {
            console.log(`File does not exist: ${fullPath}`);
            return
        }
        sh.ShellString(sassMapString).to(fullPath);
    }

    function returnMatchingFormData(sassMapName, data) {
        const matchingFormData = data[`${sassMapName}`]
        return (matchingFormData) ? matchingFormData : null
    }


    function sassMapStringConstructor(sassMapName, formData) {
        let isSpacer = (sassMapName.includes('spacers') && formData[0].trim() !== '0')
        if (isSpacer) formData.splice(0, 0, '0')
        const values = Object.values(formData).map((item, i) => `${(isSpacer) ? i : i + 1} : ${item},`)
        const sassMap = `$${sassMapName}: (${values.join('')});`
        return beautify_css(sassMap, { indent_size: 2 });
    }

}

export { overwriteSassMaps }