import sh from 'shelljs'
import {main} from "./cw-api/index.mjs";
const cwapi = { arg: process.env.npm_config_codeweavers, script: 'node src/scripts/bsk/cw-api/index.mjs' }

const flags = { cwapi }

let noFlags = true

Object.keys(flags).forEach((flag, i) => {
    if (flags[flag].arg) {
        main()
        noFlags = false
    }
})


if (noFlags) {
    sh.echo('no flags!')
    // sh.exec('node src/scripts/watcher/logic/index.mjs')
}