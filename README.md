# cog_boilerplate

Use this repo as the template for new COG website builds or as a code reference.

## To use

1) Change the proxy_url in webpack.config.json to your local IIS instance url.

2) With Node installed, type `npm install` into the console (I would suggest using git bash if on windows)

3) After installing run either:

   - `npm start` or `npm run dev` for an auto reloading development environment (requires local development)
   - `npm run dev-m` for a fast build environmment with manual reloading.
   - `npm run build` For a deployment build.

### Note

Do not deploy files from `npm start`/`npm run dev` or `npm run dev-m` Into production. This file loads css with javascript so it will destroy page score.

## To Deploy

Follow the process as normal ftp'ing files as you go. When making changes to JS or CSS/SASS, when your happy with your changes run `npm run build` and copy the files over. This will compile the js and css into optimized and minified files.
Make sure to also copy over the inc/js and inc/css folders so the file hash referencess point to the correct files.
