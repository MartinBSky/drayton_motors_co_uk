const common = require("./webpack.dev"), // For Rules common in prod and dev
  cfg = require("../webpack.config.json");

// Webpack plugins ----------------------------------------
const { merge } = require("webpack-merge");

module.exports = merge(common, {
  watch: false,

  devServer: {
    client: {
      progress: false,
      overlay: {
        errors: true,
        warnings: true
      }
    },
    compress: true,
    headers: {
      "Access-Control-Allow-Origin": "*"
    },
    historyApiFallback: false,
    hot: true,
    open: true,
    proxy: {
      '/': {
        target: `http://${cfg.proxy_url || "localhost:1337"}`,
        secure: false,
      }
    },
    watchFiles: ['**.aspx']
  }
})
