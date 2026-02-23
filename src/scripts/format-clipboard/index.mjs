#!/usr/bin/env node

import clip from "clipboardy";
import prettier from "prettier";
const firstArg = process.argv.slice(2);

const parserOption = firstArg[0] ? firstArg[0] : "html";

const content = clip.readSync();

try {
    const formatted = prettier.format(content, { parser: parserOption });
    clip.writeSync(formatted);
    console.info("Formatted code added clipboard\n");
    console.log(formatted);
} catch (e) {
    console.error(
        "Unknown error occured or maybe incorrect specified language\n",
        e
    );
}
