const path = require("path"),
  common = require("./webpack.common"); // For Rules common in prod and dev

// Webpack plugins ----------------------------------------
const { merge } = require("webpack-merge"),
  WebpackImport = require("./lib/WebpackImport"),
  TerserPlugin = require("terser-webpack-plugin");

module.exports = merge(common, {
  mode: "development",

  entry: {
    main: "./src/dev.js",
  },

  externals: {
    youtube: './src/js/externals/youtube.js'
  },

  devtool: "eval-source-map",
  watch: true,

  output: {
    filename: "dev-bundled.js",
    path: path.resolve(__dirname, "tmp")
  },

  // Plugins ----------------------------------------------
  plugins: [
    new WebpackImport(),
  ],

  optimization: {
    minimize: false,
    minimizer: [new TerserPlugin({
      parallel: true,
    })]
  },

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
            }
          }, // 3. Turn CSS into JS
          {
            loader: "postcss-loader",
            options: {
              postcssOptions: {
                plugins: [require("autoprefixer")]
              }
            },
          }, // 2. Process CSS with autoprefixer
          { 
            loader: "sass-loader",
            options: {
              // Prefer 'dart-sass'
              implementation: require('sass')
            }
          } // 1. Turn SASS into CSS
        ]
      },
    ],
  },
});