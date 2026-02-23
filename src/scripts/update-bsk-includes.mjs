import sh from 'shelljs'

const dirs = Array.from(sh.find('./inc/bluesky-elements/')).filter(item => sh.test('-d', item))
dirs.shift()

dirs.forEach(dir => sh.rm(`${dir}/templates.aspx`))

dirs.forEach(dir => {
    const x = sh.ls(dir).filter(item => item.includes('.html'))
    x.forEach(item => sh.echo(`<!--#include file="/${dir}/${item}" -->`).toEnd(`./${dir}/templates.aspx`))
})