import { writeFileSync } from 'fs';
import beautify from 'js-beautify';


function formatAndWriteWebConfig(webConfigAsAnArrayOfLines) {

    const editedWebConfig = webConfigAsAnArrayOfLines.join('\n')

    const beautifyConfigOptions = {
        wrap_attributes: 'preserve',
        max_preserve_newlines: 0
    }

    const beautifiedEditedWebConfig = beautify.html(editedWebConfig, beautifyConfigOptions)

    writeFileSync('web.config', beautifiedEditedWebConfig.split('\n').filter(line => line.trim() !== '').join('\n'))

    console.log('\x1b[33m%s\x1b[0m', 'web.config has been updated for local development. Happy coding!')

  }


export { formatAndWriteWebConfig }