import sh from 'shelljs'

const launch = {arg : process.env.npm_config_launch, script : 'node src/scripts/watcher/logic/launch.mjs'}
const make = { arg : process.env.npm_config_make, script : 'node src/scripts/watcher/logic/make.mjs'}
const merge = { arg : process.env.npm_config_merge, script : 'node src/scripts/watcher/logic/merge.mjs'}
const compile = { arg : process.env.npm_config_compile, script : 'node src/scripts/watcher/logic/compile.mjs'}

const flags = {
    launch,
    make,
    merge,
    compile
}

let noFlags = true
let flagPassed

Object.keys(flags).forEach((flag,i) => {
    if (flags[flag].arg) {
        sh.exec(`${flags[flag].script}`)
        noFlags = false
    }
})


if (noFlags) {
    sh.exec('node src/scripts/watcher/logic/index.mjs')
}