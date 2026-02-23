import sh from "shelljs";

function writeFileToPath({
    dataToWrite,
    stringToBeConvertedIntoFileName,
    relFilePathNotIncFileName
} = {}) {

    const fileName = stringToBeConvertedIntoFileName.replace(/^\//, "").replace(/\/$/, "-").replace(/\s/g, "-").replace(/\-\-\-/g, "-").toLowerCase();
    const relPathWithEndingSlash = relFilePathNotIncFileName.endsWith("/") ? relFilePathNotIncFileName : `${relFilePathNotIncFileName}/`;

    if (!sh.test("-d", relPathWithEndingSlash)) {
        sh.mkdir("-p", relPathWithEndingSlash);
    }

    const filePath = `${relPathWithEndingSlash}${fileName}.json`;
    sh.ShellString(JSON.stringify(dataToWrite, null, 2)).to(filePath);
}

export { writeFileToPath };