const common = require("./webpack.dev"), // For Rules common in prod and dev
  cfg = require("../webpack.config.json");

// Webpack plugins ----------------------------------------
const { merge } = require("webpack-merge"),
  BrowserSyncPlugin = require("browser-sync-webpack-plugin");

module.exports = merge(common, {
  // Plugins ----------------------------------------------
  plugins: [
    new BrowserSyncPlugin({
      proxy: cfg.proxyUrl || "localhost:1337",
      files: [
        "*.aspx",
        "**/*.aspx",
        "*.ascx",
        "**/*.ascx",
      ],
      ignore: [
        "node_modules/**",
        "webpack/tmp/**",
        '!inc/css*',
        '!inc/js*',
      ]
    }),
  ],
});