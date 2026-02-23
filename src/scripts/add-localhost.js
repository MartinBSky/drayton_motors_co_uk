const shell = require("shelljs");
const chalk = require("chalk");

const readline = require("readline").createInterface({
  input: process.stdin,
  output: process.stdout,
});

readline.question(
  `This script will create a new webpack.config.json with your chosen localhost port. ${chalk.yellow(
    "Add the localhost port number now: "
  )}`,
  (ans) => {
    shell
      .echo(`{"proxyUrl": "localhost:${ans}"}`)
      .to("webpack.config.json");
    readline.close();
  }
);
