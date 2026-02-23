import sh from 'shelljs'

function setDataAndRenderFromTemplate(config, franchise, file, matterFile, fileName) {
    const dataToRender = config[franchise][file] ? config[franchise][file] : matterFile.data;
    dataToRender.global = config[franchise]['global'];
    delete dataToRender.global.path
    const populateTemplate = (data, content) => eval('`' + content + '`');
    const populatedTemplate = populateTemplate(dataToRender, matterFile.content).replace(/^\s*[\r\n]/gm, '').trim();

    // Write to file
    if (!sh.test('-d', `./${franchise}`)) sh.mkdir(`./${franchise}`)
    const directories = fileName.split('/').filter(item => !/aspx|ascx/.test(item)).join('/')
    if (!sh.test('-d', `./${franchise}/${directories}`)) sh.mkdir('-p', `./${franchise}/${directories}`)
    sh.ShellString(populatedTemplate).to(`./${franchise}/${fileName}`);
    return
  }

export { setDataAndRenderFromTemplate }