import sh from 'shelljs';
import chalk from 'chalk';
import { input } from '@inquirer/prompts';

sh.echo(`This script will create a new webpack.config.json with your chosen localhost port`);
const answer = await input({ message: 'Add the localhost port number now: ' });
sh.ShellString(`{"proxyUrl": "localhost:${answer}"}`).to("webpack.config.json");
sh.echo(`${chalk.yellow("Done!")} You added localhost:${answer} to webpack.config.json`);

