import sh from "shelljs";
import inquirer from "inquirer";
import { promptAndReturnResult } from "./prompt-and-return-result.mjs";

export async function main() {
    const x = await promptAndReturnResult();
    const atMsg = `you chose AutoTransact`;
    if (x.includes("AutoTransact")) updateMainCwInclude();
    console.log(
        "You're includes are all set up! Follow the instructions in the Docs to complete the CW API set up from here."
    );
}

function lineUpdates(line) {
    const str = `${"\t"}<!--#include file="/inc/modules/cw-api/hidden/literals-autotransact.aspx" -->${"\n"}`;
    if (
        line.includes(
            `#include file="/inc/modules/cw-api/hidden/literals.aspx"`
        )
    ) {
        return str + line;
    } else if (line.includes(`finance-type-selection-buttons.aspx"`)) {
        return line.replace(`buttons.aspx"`, `buttons-autotransact.aspx"`);
    } else {
        return line;
    }
}

function updateMainCwInclude() {
    const pathToMainCwFileToEdit =
        "inc/modules/cw-api/codeweavers-finance-details.aspx";
    let file = sh.cat(pathToMainCwFileToEdit).toString();

    const arr = file.split("\n").map((line) => lineUpdates(line));

    const UpdatedVersionOfFile = arr.join("\n");

    sh.ShellString(UpdatedVersionOfFile).to(pathToMainCwFileToEdit);
}
