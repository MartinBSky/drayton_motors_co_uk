#!/usr/bin/env bash

function updateTemplateIncludes() {

    templates=$(find inc/bluesky-elements -type f -name "*.html")

    makeArrayFromTemplates() {
        local -n array=$1
        local IFS=$'\n'
        array=($templates)
    }

    makeArrayFromTemplates templatesArray

    rm inc/bluesky-elements/templates.aspx
    for i in "${templatesArray[@]}"

    do
        printf "\n<!--#include file=\"%s\" -->" "/$i" >> "inc/bluesky-elements/templates.aspx"
    done

}

