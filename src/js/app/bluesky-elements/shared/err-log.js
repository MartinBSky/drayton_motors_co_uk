// Provide standardised error, warning and log message
// prefixes for easy identification in the console.
function bskErr(...args) {
    console.error("BSK Error: ", ...args);
}

function bskWarn(...args) {
    console.warning("BSK Warning: ", ...args);
}

function bskLog(...args) {
    console.log("BSK Log: ", ...args);
}

export { bskErr, bskWarn, bskLog };
