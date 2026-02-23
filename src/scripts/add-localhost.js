const shell = require("shelljs");
const chalk = require("chalk");

const readline = require("readline").createInterface({
  input: process.stdin,
  output: process.stdout,
});

readline.question(
  `This script will create a new webpack.config.json with your chosen localhost port. ${chalk.green(
    "Add the localhost port number now: "
  )}`,
  (ans) => {
    const webpackConfig = new shell.ShellString(`{"proxyUrl": "localhost:${ans}"}`);
    webpackConfig.to("webpack.config.json");
    shell.echo(`

    ${chalk.yellow("Done!")} You added localhost:${ans} to webpack.config.json

    `);
    readline.close();
  }
);
