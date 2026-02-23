import sh from "shelljs";
const data = JSON.parse(sh.cat("./bsk-form-data.json"))[0]

console.log(data)