const sh = require("shelljs");

const dirName = "simple-test";
const didFindDir = sh
    .ls(".")
    .filter((dir) => dir.includes(dirName))[0];

if (!didFindDir) {
    console.log(`No directory named ${dirName} found`);
    return;
}

console.log(`Removing ${dirName}`);
sh.rm("-rf", dirName);
