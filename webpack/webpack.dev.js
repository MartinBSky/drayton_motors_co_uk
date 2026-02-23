const path = require("path");
const Sass = require("sass");
const AutoprefixerPlugin = require("autoprefixer");

const { merge } = require("webpack-merge");

const common = require("./webpack.common"); // For Rules common in prod and dev

// Webpack plugins ----------------------------------------
const WebpackImport = require("./lib/WebpackImport");

module.exports = merge(common, {
  mode: "development",

  entry: {
    main: [
      "./src/vendor.js",
      "./src/main.js",
      "./src/bootstrap.js",
    ],
    jquery: [
      "./src/jquery",
    ],
  },

  devtool: "eval-source-map",

  watch: true,

  output: {
    filename: "[name]-bundled.js",
    path: path.resolve(__dirname, "tmp"),
  },

  // Plugins ----------------------------------------------
  plugins: [
    new WebpackImport({
      hot: true,
    }),
  ],

  // Rules ------------------------------------------------
  module: {
    rules: [
      {
        test: /\.s[ac]ss$/i,
        use: [
          "style-loader", // 4. Load JS into HTML
          {
            loader: "css-loader",
            options: {
              url: false,
            },
          }, // 3. Turn CSS into JS
          {
            loader: "postcss-loader",
            options: {
              postcssOptions: {
                plugins: [AutoprefixerPlugin],
              },
            },
          }, // 2. Process CSS with autoprefixer
          {
            loader: "sass-loader",
            options: {
              // Prefer 'dart-sass'
              implementation: Sass,
            },
          }, // 1. Turn SASS into CSS
        ],
      },
    ],
  },
});
