function setForLocalDevelopmentAndReturnAsAnArrayOfLines(webConfigAsAnArrayOfLines) {

    for (let [index, line] of webConfigAsAnArrayOfLines.entries()) {

      if (line.match(/debug="[t,T]rue"/)) {

        console.log(`No changes made to web.config. It has already been set for local development :)`)
        process.exit(0)

      }

    }


    for (let [index, line] of webConfigAsAnArrayOfLines.entries()) {

      if (line.match(/debug="[f,F]alse"/)) {

        webConfigAsAnArrayOfLines[index] = line.replace(/debug="[f,F]alse"/, `debug="true"`)
      }

      if (line.match(/mode="[r,R]emote[o,O]nly"/)) {

        webConfigAsAnArrayOfLines[index] = line.replace(/mode="[r,R]emote[o,O]nly"/, `mode="Off"`)
      }

      if (line.match(/<http[e,E]rrors/)) {

        webConfigAsAnArrayOfLines[index] = line.replace(/(<http[e,E]rrors)/, `<!-- $1`)
      }

      if (line.match(/<\/httpErrors/)) {

        webConfigAsAnArrayOfLines[index] = line.replace(/(<\/http[e,E]rrors.*)/, '$1 !-->')
      }

      if (line.match(/<location/) && line.match(/location path="css|CSS|js|JS"/) && webConfigAsAnArrayOfLines[index + 1].trim().match(/<system.webServer>/) && webConfigAsAnArrayOfLines[index + 3].trim().match(/<clientCache/)){

        const nextLine = webConfigAsAnArrayOfLines[index + 1]

        const customHeadersLineStrToInject = `<httpProtocol><customHeaders><add name="Cache-Control" value="no-store, must-revalidate" /></customHeaders></httpProtocol>`

        webConfigAsAnArrayOfLines[index + 1] = nextLine.replace(/(.*)/, `$1${customHeadersLineStrToInject}`)

        const clientCacheLine = webConfigAsAnArrayOfLines[index + 3]

        webConfigAsAnArrayOfLines[index + 3] = clientCacheLine.replace(/.*/, `<clientCache cacheControlMode="DisableCache" />`)

      }


    }

    return webConfigAsAnArrayOfLines
  }

export { setForLocalDevelopmentAndReturnAsAnArrayOfLines }