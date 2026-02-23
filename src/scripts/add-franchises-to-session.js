const shell = require("shelljs");
const chalk = require("chalk");

const readline = require("readline").createInterface({
  input: process.stdin,
  output: process.stdout,
});

readline.question(
  `Add all franchises as a comma separated list. ${chalk.green(
    "e.g 'mg,fiat,bmw' "
  )}`,
  (ans) => {
    const franchises = ans.split(",");
    const franchisesForArray = franchises.map((f) => `"${f}"`).join(",");
    const franchisesStringForVB = `Dim siteFranchises() As String = {${franchisesForArray}}`;

    shell.sed('-i', /Dim siteFranchises().*/, franchisesStringForVB, 'inc/js/js-head.aspx');
    shell.echo(`

    ${chalk.yellow("Done!")} You added ${franchisesStringForVB} to inc/js/js-head.aspx


    You can now use dynamic includes across the site. e.g.

    ${chalk.greenBright('<% include(Session("brand"),"/inc/components/header.aspx") %>')}

    Will check the url and include the correct path for the brand or group and add it to the header include.

    `)
    readline.close();
  }
);
