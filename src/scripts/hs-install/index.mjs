import sh from 'shelljs'
import chalk from "chalk";
import inquirer from "inquirer";

const hsIntall = {
    init() {
        this.cloneRepo()
        this.removeGitHistory()
        this.packageUpdate()
        this.gitIgnore()
        this.moveFiles()
        this.webpackProd()
        this.webpackLib()
        this.hsLegacy()
        this.webpackHsBSK()
        this.hsLayout()
    },
    cloneRepo() {
        if (sh.test('-d', './src/hypersearch')) {
            sh.echo(`${chalk.yellow("⏭  HyperSearch already cloned")}`);
        } else {
            // clones the repo
            sh.exec('git clone https://github.com/MBBluesky/hypersearch-boilerplate.git ./src/hypersearch')
            // Remove the .git history
            sh.exec('rm -rf ./src/hypersearch/.git')
            sh.echo(`${chalk.green("✅ HyperSearch Repo Cloned")}`);
        }
    },
    removeGitHistory() {
        if (sh.test('-d', './src/hypersearch/.git')) {
            sh.exec('rm -rf ./src/hypersearch/.git')
            sh.echo(`${chalk.green("✅ Git history removed")}`);
        } else {
            sh.echo(`${chalk.yellow("⏭️  Git history already removed")}`);
        }
    },
    packageUpdate() {
        let packageJson = sh.cat('package.json')

        if (packageJson.includes('workspaces')) {
            sh.echo(`${chalk.yellow("⏭️  Workspaces already added")}`);
        } else {
            sh.exec('sed -i \'s/"repository": {/"workspaces": [  \\n    "src\\/hypersearch"  \\n  ],\\n  "repository": {/g\' package.json')
            sh.echo(`${chalk.green("✅ Workspace added to package.json")}`);
        }

        if (packageJson.includes('webpack.hypersearch.js') && packageJson.includes('webpack.tinysearch.js')) {
            sh.echo(`${chalk.yellow("⏭️  HyperSearch & TinySearch Scripts already added to package.json")}`);
        } else {
            sh.exec('sed -i \'s/"build": "webpack --env node_env=production --config webpack\\/webpack.prod.js",/"build": "webpack --env node_env=production --config webpack\\/webpack.prod.js",\\n    "hs": "webpack serve --mode development --config webpack\\/webpack.hypersearch.js",\\n    "ts": "webpack serve --mode development --config webpack\\/webpack.tinysearch.js",/g\' package.json')
         
            sh.exec('npm i vue-loader vue ts-loader --save')
            sh.exec('npm i')
            sh.echo(`${chalk.green("✅ HyperSearch Scripts added to package.json")}`);
        }

    },
    gitIgnore() {
        let gitIgnore = sh.cat('.gitignore')
        if (gitIgnore.includes('inc/head/hypersearch.aspx') && gitIgnore.includes('inc/head/tinysearch.aspx')) {
            sh.echo(`${chalk.yellow("⏭️  HyperSearch & TinySearch head files already added to .gitignore")}`);
        } else {
            sh.exec('sed -i \'$a inc/head/hypersearch.aspx\' .gitignore')
            sh.exec('sed -i \'$a inc/head/tinysearch.aspx\' .gitignore')
            sh.echo(`${chalk.green("✅ HyperSearch & TinySearch head file added to .gitignore")}`);
        }
    },
    moveFiles() {
        if (sh.test('-d', './inc/components/hypersearch')) {
            sh.echo(`${chalk.yellow("⏭️  HyperSearch tsconfig & include files moved already")}`);
        } else {
            sh.exec('mv ./src/hypersearch/ins/base/tsconfig.json ./')
            sh.exec('mv ./src/hypersearch/ins/base/inc/components/hypersearch/ ./inc/components/')
            sh.exec('mv ./src/hypersearch/ins/base/webpack/webpack.hypersearch.js ./webpack/')
            sh.exec('mv ./src/hypersearch/ins/base/webpack/webpack.tinysearch.js ./webpack/')
            sh.exec('mv -f ./src/hypersearch/ins/base/webpack/webpack.common.js ./webpack/')
            sh.exec('mv ./src/hypersearch/ins/base/webpack/lib/HypersearchDev.js ./webpack/lib/')
            sh.exec('mv ./src/hypersearch/ins/base/webpack/lib/HypersearchProd.js ./webpack/lib/')
            sh.exec('rm -rf ./src/hypersearch/ins/')
            sh.echo(`${chalk.green("✅ - HyperSearch tsconfig & include files have been moved")}`);
        }
    },
    webpackProd() {
        let webpackProd = sh.cat('webpack/webpack.prod.js')
        if (webpackProd.includes('{ VueLoaderPlugin } = require("vue-loader")')) {
            sh.echo(`${chalk.yellow("⏭️  Hypersearch/Tinysearch already added to webpack.prod.js")}`);
        } else {
            sh.exec('cat src/scripts/hs-install/webpackProd.js > webpack/webpack.prod.js');

            sh.echo(`${chalk.green("✅ Hypersearch/Tinysearch added to webpack.prod.js")}`);
        }
    },
    webpackLib() {
    
        const webpackLibImportAssets = sh.cat('webpack/lib/importDistAssets.js');
        const webpackLibImport = sh.cat('webpack/lib/WebpackImport.js');
        const webpackIncFilesInterface = sh.cat('webpack/lib/IncFilesInterface.js');

        if (webpackLibImportAssets.includes('<!--#include file = "/dist/assets-hypersearch.aspx" -->')) {
            sh.echo(`${chalk.yellow("⏭️  Hypersearch/Tinysearch already added to webpack/lib/importDistAssets.js")}`);
        } else {
            sh.exec('cat src/scripts/hs-install/importDistAssets.js > webpack/lib/importDistAssets.js');
            sh.echo(`${chalk.green("✅ Hypersearch/Tinysearch added to webpack/lib/importDistAssets.js")}`);
        }

        if (webpackLibImport.includes('hypersearch')) {
            sh.echo(`${chalk.yellow("⏭️  Hypersearch/Tinysearch already added to webpack/lib/WebpackImport.js")}`);
        } else {
            sh.exec('cat src/scripts/hs-install/webpackImport.js > webpack/lib/WebpackImport.js');
            sh.echo(`${chalk.green("✅ Hypersearch/Tinysearch added to webpack/lib/WebpackImport.js")}`);
        }

        if (webpackIncFilesInterface.includes('hypersearch:')) {
            sh.echo(`${chalk.yellow("⏭️  Hypersearch/Tinysearch already added to webpack/lib/IncFilesInterface.js")}`);
        } else {
            sh.exec('cat src/scripts/hs-install/incFilesInterface.js > webpack/lib/IncFilesInterface.js');
            sh.echo(`${chalk.green("✅ Hypersearch/Tinysearch added to webpack/lib/IncFilesInterface.js")}`);
        }
    
    },
    hsLegacy() {
        let tinysearchScript = sh.cat('src/hypersearch/widgets/tinySearch/widget.ts');

        if (tinysearchScript.includes('import "./assets";')) {
            tinysearchScript = tinysearchScript.replace('import "./assets";', '');
        } else {
            sh.echo(`${chalk.yellow("⏭️  TinySearch assets already removed")}`);
        }
    },
    webpackHsBSK() {
    
        const webpackHS = sh.cat('webpack/webpack.hypersearch.js');
        const webpackTS = sh.cat('webpack/webpack.tinysearch.js');

        if (webpackHS.includes('./src/js/app/bluesky-elements/index.js')) {
            
        } else {
            sh.exec('sed -i \'s/\\.\\/src\\/hypersearch\\/main\\.ts/\\.\\/src\\/hypersearch\\/main\\.ts\\",\\n    \\"\\.\\/src\\/js\\/app\\/bluesky-elements\\/index\\.js/g\' webpack/webpack.hypersearch.js');
            
            sh.echo(`${chalk.green("✅ Hypersearch/Tinysearch added to webpack/lib/importDistAssets.js")}`);
        }

        if (webpackTS.includes('./src/js/app/bluesky-elements/index.js')) {
            
        } else {

            sh.exec('sed -i \'s/\\.\\/src\\/hypersearch\\/widgets\\/tinySearch\\/widget\\.ts/\\.\\/src\\/hypersearch\\/widgets\\/tinySearch\\/widget\\.ts\\",\\n    \\"\\.\\/src\\/js\\/app\\/bluesky-elements\\/index\\.js/g\' webpack/webpack.tinysearch.js');

            sh.echo(`${chalk.green("✅ Hypersearch/Tinysearch added to webpack/lib/importDistAssets.js")}`);
        }
    
    },
    hsLayout() { 
        const prompt = inquirer.createPromptModule();

        prompt([
        {
            type: "list",
            name: "choice",
            message: "What layout option would you like?",
            choices: ['Standard', 'Offcanvas', 'Standard No Banner'],
        },
        ]).then((answers) => {
            const ans = answers.choice

            if (ans === 'Standard') {
                sh.echo(`${chalk.green("✅ Standard layout added")}`);
                sh.exec('sed -i \'s/import Layout from ".\\/layout\\/standard.vue";/import Layout from ".\\/layout\\/standard.vue";/g\' src/hypersearch/components/search/Search.vue')
            } else if (ans === 'Offcanvas') {
                sh.echo(`${chalk.green("✅ Offcanvas layout added")}`);
                sh.exec('sed -i \'s/import Layout from ".\\/layout\\/standard.vue";/import Layout from ".\\/layout\\/offcanvas.vue";/g\' src/hypersearch/components/search/Search.vue')
            } else if (ans === 'Standard No Banner') {
                sh.echo(`${chalk.green("✅ Standard No Banner layout added")}`);
                sh.exec('sed -i \'s/import Layout from ".\\/layout\\/standard.vue";/import Layout from ".\\/layout\\/standard-no-banner.vue";/g\' src/hypersearch/components/search/Search.vue')
            } else {
                sh.echo(`${chalk.red("❌  No layout selected")}`);
            }
            
        });

    },



}

hsIntall.init()
