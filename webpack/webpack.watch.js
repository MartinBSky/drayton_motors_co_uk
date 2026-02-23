const { merge } = require("webpack-merge");
const common = require("./webpack.dev"); // For Rules common in prod and dev
const cfg = require("../webpack.config.json");

if (!cfg.proxyUrl) {
  console.warn("\x1b[33m" + "[James says] - No proxy Url found: You need to run `npm run init`");

  throw new Error({
    name: "No proxy Url found",
    message: "You need to run `npm run init`",
  });
}

// Webpack plugins ----------------------------------------

module.exports = merge(common, {
  watch: false,

  devServer: {
    client: {
      progress: false,
      overlay: {
        errors: true,
        warnings: true,
      },
    },
    compress: true,
    headers: {
      "Access-Control-Allow-Origin": "*",
    },
    historyApiFallback: false,
    hot: true,
    open: true,
    proxy: {
      "/": {
        target: `http://${cfg.proxyUrl}`,
        secure: false,
      },
    },
    watchFiles: ["**.aspx"],
  },
});
