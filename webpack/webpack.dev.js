const path = require("path"),
  common = require("./webpack.common"); // For Rules common in prod and dev

// Webpack plugins ----------------------------------------
const { merge } = require("webpack-merge"),
  WebpackImport = require("./lib/WebpackImport"),
  TerserPlugin = require("terser-webpack-plugin");
  
module.exports = merge(common, {
  mode: "development",
  devtool: "source-map",
  entry: "./src/index.js",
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
    minimize: true,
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
          "css-loader", // 3. Turn CSS into JS
          {
            loader: "postcss-loader",
            options: {
              postcssOptions: {
                plugins: [require("autoprefixer")]
              }
            },
          }, // 2. Process CSS with autoprefixer
          "sass-loader" // 1. Turn SASS into CSS
        ]
      },
    ],
  },
});