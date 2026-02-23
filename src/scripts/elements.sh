#!/usr/bin/env bash

source src/scripts/update-template-includes.sh

# pull latest changes from bluesky-elements repo into BP

function pull {
    git fetch bsk
    rm -rf inc/templates-merge inc/bluesky-elements src/js/app/bluesky-elements
    git co bsk/main -- 'inc/templates-merge/*' 'src/js/app/bluesky-elements/*' 'inc/bluesky-elements/*'
    updateTemplateIncludes
}


# push latest changes from BP into bluesky-elements repo

function push {
    current=$(git branch --show-current)
    git fetch bsk
    git push -f bsk "$current":sync
}


# list all components
function list {
    # list out all files with find
    printf 'All Components: \n\n'
    find inc/bluesky-elements -type f -name "*.html" -exec basename {} \; | sed 's/.html$//g'
}


# paste component to dir

function paste {
    componentName=$(clipboard | grep -o "bsk-element=\".*\"" | sed -n 's/^.*"\(.*\)".*$/\1/p')
    clipboard > "inc/bluesky-elements/custom/$componentName.aspx"
    printf "\n<!--#include file=\"%s\" -->" "/inc/bluesky-elements/custom/$componentName.aspx" >> "inc/bluesky-elements/custom/custom-templates.aspx"
    echo "Created template for $componentName"
}


#check the arg and call matching function
case $1 in
    "pull") pull ;;
    "push") push ;;
    "list") list ;;
    "paste") paste ;;
    *) echo "Invalid argument. Use one of the following: pull, push, list, paste" ;;
esac