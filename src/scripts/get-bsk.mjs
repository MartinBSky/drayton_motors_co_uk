import sh from 'shelljs'
import chalk from "chalk";

const getBsk = {
    dirs: null,
    repeatersWithBskTags: {},
    fileCache: {},
    allFiles: null,
    onlyAscxFiles: null,
    onlyAspxFiles: null,
    regex: null,
    ignoreDirs: [
        'Admin',
        'App_Code',
        'App_WebReferences',
        'aspnet_client',
        'Bin',
        'COG',
        '_dev',
        'node_modules',
        'webpack',
        '~partytown',
        'src',
        '_imageCache',
        'assets',
        'devtool',
        'bluesky-elements',
    ],
    //
    init() {
        this.setDirs()
        this.setAllFiles()
        this.setAscxFiles()
        this.setAspxFiles()
        this.addRepeatersWithBsk(this.onlyAscxFiles)
        this.regex = this.setRepeaterPathsAsRegex()
        this.actOnAllFiles()
        this.actOnEachAspxFile()
        this.actOnEachAscxFile()
        this.removeCoreTemplates()
    },
    removeCoreTemplates() {
        sh.sed('-i', '<!--#include file="/inc/bluesky-elements/templates.aspx" -->', '', "./inc/js/js-foot.aspx")
    },
    setDirs() {
        const ignoreRegex = new RegExp(`^(${this.ignoreDirs.join('|')})$`)
        this.dirs = Array.from(sh.ls('./'))
            .filter(dir => sh.test('-d', dir))
            .filter(dir => !dir.match(ignoreRegex))
    },
    setAllFiles() {
        let allArr = ['./default.aspx']
        allArr.push(...Array.from(sh.ls(`./`)).filter(file => file.match(/\.as[p|c]x$/)))
        this.dirs.forEach(dir => {
            allArr.push(...Array.from(sh.find(`${dir}/`)).filter(file => file.match(/\.as[p|c]x$/)))
        })
        this.allFiles = new Set(allArr)
    },
    setAscxFiles() {
        let ascxArr = []
        ascxArr = Array.from(this.allFiles).filter(file => this.containsBsk(file) && file.match(/\.ascx$/))
        this.onlyAscxFiles = new Set(ascxArr)
    },
    setAspxFiles() {
        let aspxArr = []
        aspxArr = Array.from(this.allFiles).filter(file => this.containsBsk(file) && file.match(/\.aspx$/))
        this.onlyAspxFiles = new Set(aspxArr)
    },
    actOnAllFiles() {
        [...this.allFiles].filter(file => file.match(/\.aspx$/)).forEach(f => this.addParentFiles(this.regex, f))
    },
    actOnEachAspxFile() {
        // this.onlyAspxFiles.forEach(f => this.addParentFiles(this.regex, f))
        this.onlyAspxFiles.forEach(f => this.checkForMatchesAndRenderIncludes(f))
    },
    actOnEachAscxFile() {
        for (const obj in this.repeatersWithBskTags) {
            if (this.repeatersWithBskTags[obj].parentFiles.length > 0) {
                this.checkForMatchesAndRenderIncludes(this.repeatersWithBskTags[obj].path, true)
            }
        }
    },
    readFile(filePath) {
        if (!this.fileCache[filePath]) {
            this.fileCache[filePath] = sh.cat(`./${filePath}`).toString();
        }
        return this.fileCache[filePath];
    },
    containsBsk(file) {
        return this.readFile(`./${file}`).includes('<bsk-')
    },
    addRepeatersWithBsk(onlyAscxFiles) {
        onlyAscxFiles.forEach(file => this.repeatersWithBskTags[file] = { path: file, parentFiles: [], bskTags: [] })
        if (this.repeatersWithBskTags['COGTemplates/Vehicles/CarRepeat.ascx']) {
            // Add includes for vehicle cards to shortlist page
            this.repeatersWithBskTags['COGTemplates/Vehicles/CarRepeat.ascx'].parentFiles.push('shortlist/default.aspx')
        }
    },
    checkForMatchesAndRenderIncludes(page, isAscx = false) {
        if (page === undefined) return
        const file = this.readFile(page);
        const { bskIncludeMatches, bskTagMatches } = this.checkforBskIncludesAndTags(file)
        this.cleanUpIncludes(bskIncludeMatches, page)
        const uniqueTags = new Set(this.returnBskTags(bskTagMatches))

        if (isAscx) {
            this.repeatersWithBskTags[page].bskTags = bskTagMatches
            this.repeatersWithBskTags[page].parentFiles.forEach(parentFile => {
                const { bskIncludeMatches } = this.checkforBskIncludesAndTags(this.readFile(parentFile))
                this.cleanUpIncludes(bskIncludeMatches, parentFile)
                uniqueTags.forEach(tag => this.renderIncludes(tag, this.readFile(parentFile), parentFile))
            })
        } else {
            uniqueTags.forEach(tag => this.renderIncludes(tag, file, page))
        }

    },
    setRepeaterPathsAsRegex() {
        const repeaterPaths = Object.keys(this.repeatersWithBskTags).map(key => key.replaceAll("/", "\\/"))
        const str = repeaterPaths.join('|')
        return new RegExp(str, 'g')
    },
    addParentFiles(regex, path) {
        const file = this.readFile(path);
        const parentPath = path
        if (file.match(regex)) {
            let pathsToAddTo = new Set(file.match(regex))
            pathsToAddTo.forEach(pathToAdd => this.repeatersWithBskTags[pathToAdd].parentFiles.push(parentPath))
        }

    },
    renderIncludes(tag, file, page) {
        const tagRelPath = sh.find(`./inc/bluesky-elements/`).filter((file) => { return file.match(`${tag.trim()}.html`); });
        if (tagRelPath.length === 0) {
            console.error(`${chalk.red('Error:')} No file found for ${chalk.red(tag.trim() + '.html')} in inc/bluesky-elements/ or its children. Include will not be added to ${chalk.yellow(page)}.`)
            return;
        }
        const include = `<!--#include file="/${tagRelPath}" -->`
        const isFullPage = file.match(/<html.*?>/g) ? true : false;
        if (isFullPage) {
            sh.sed('-i', /<\/form.*?>/, `$&\n${include}`, `./${page}`)
        } else {
            sh.ShellString(`\n${include}`).toEnd(`./${page}`)
        }
    },
    checkforBskIncludesAndTags(file) {
        const bskIncludeRegex = /(<!--#include file="\/inc\/bluesky-elements\/.*?html" -->)/g;
        const bskRegex = /<(bsk-.*?)[\s|>]/g;
        const bskIncludeMatches = file.match(bskIncludeRegex);
        const bskTagMatches = file.match(bskRegex);
        return { bskIncludeMatches, bskTagMatches }
    },
    cleanUpIncludes(bskIncludeMatches, page) {
        if (bskIncludeMatches) {
            bskIncludeMatches.forEach(match => {
                const file = this.readFile(page);
                let updatedFile = file.replaceAll(match, '');
                const nonEmptyLines = updatedFile
                .split('\n')
                .filter(line => line.trim() !== '')
                .join('\n');
                updatedFile = nonEmptyLines
                this.fileCache[page] = updatedFile;
            });
            sh.ShellString(this.readFile(page)).to(`./${page}`)
        }
    },
    returnBskTags(bskTagMatches) {
        if (!bskTagMatches) return;
        return bskTagMatches.map(match => match.replace(/<|>/g, ''));
    }
}

getBsk.init()