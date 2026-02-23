import sh from 'shelljs';
import chalk from 'chalk';
import { input, select } from '@inquirer/prompts';


const buildOrMaintenance = await select({
  message: '\nAre you working on a build or maintenance/bespoke?',
  choices: [
    {
      name: 'maintenance/bespoke',
      value: 'maintenance',
      description: `You WILL NOT be prompted for franchises that will be added to the siteFranchises() List`,
    },
    {
      name: 'build',
      value: 'build',
      description: `You WILL be prompted for franchises that will be added to the siteFranchises() List`,
    },

  ],
});


if (buildOrMaintenance === 'build') {
  const franchises = await input({ message: 'Add all franchises as a comma separated list. e.g "mg,fiat,bmw"' });
  const franchisesArray = franchises.split(",").map(franchise => `"${franchise.trim()}"`).join(",");
  const franchisesStringForVB = `Dim siteFranchises() As String = {${franchisesArray}}`;
  sh.sed('-i', /Dim siteFranchises().*/, franchisesStringForVB, 'inc/js/js-head.aspx');
  sh.echo(`${chalk.yellow("Done!")} You added ${franchisesStringForVB} to inc/js/js-head.aspx\n\n`);
  sh.echo(`You can now use Session("brand") across the site. e.g. ${chalk.green('<% include(Session("brand"),"/inc/components/header.aspx") %>\n')}\n`);
}


