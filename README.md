# cog_boilerplate

## GitHub branches

- `dev` - http://boilerplate.dev.cogplatform.co.uk/

Mix of all the jobs being worked on. Automatically deploy changes to http://boilerplate.dev.cogplatform.co.uk/ on merge to `dev` branch. 

- `live` - http://boilerplate.vm.live1.cogplatform.co.uk

Production site, deployed through GitHub releases to http://boilerplate.vm.live1.cogplatform.co.uk using `main` branch.

## Working locally

1) Setup an IIS site with this directory

2) With Node installed, type `npm install` into the console (I would suggest using git bash if on windows)

3) Grab the Vanilla files from your sites directory via ftp

4) Run the script `npm run init`

5) Run through the prompts in the console, enter your IIS port and enter yes to update your vanilla files for local development

6) After installing run either:

   - `npm start` or `npm run dev` for an auto reloading development environment (requires local development/windows) <--- Recomended
   - `npm run dev-m` for a fast build environmment with manual reloading.
   - `npm run build` For a deployment build.

> Boilerplate Version - v2.0.0
