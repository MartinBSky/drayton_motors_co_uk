const { vendor } = require("postcss");
const { merge } = require("webpack-merge"),
  common = require("./webpack.common"),
  path = require("path"),
  MiniCssExtractPlugin = require("mini-css-extract-plugin"),
  { CleanWebpackPlugin } = require("clean-webpack-plugin"),
  { WebpackManifestPlugin } = require("webpack-manifest-plugin"),
  CssMinimizerPlugin = require("css-minimizer-webpack-plugin"),
  TerserPlugin = require("terser-webpack-plugin"),
  UpdateHashes = require("./lib/UpdateHashes");

module.exports = merge(common, {
  mode: "production",
  
  entry: {
    main: "./src/main.js",
    vendor: "./src/vendor.js"
  },

  externals: {
    youtube: './src/js/externals/youtube.js'
  },

  output: {
    filename: "[name].[contenthash].js",
    chunkFilename: "[name].[contenthash].js",
    publicPath: "",
    path: path.resolve(__dirname, "../dist")
  },

  // Optimization -----------------------------------------
  optimization: {
    minimize: true,
    minimizer: [
      new CssMinimizerPlugin({
        parallel: true,
        minimizerOptions: {
          preset: [
            'default',
            {
              discardComments: { removeAll: true },
            }
          ]
        }
      }),
      new TerserPlugin({
        parallel: true,
        terserOptions: {
          mangle: {
            keep_fnames: /\$|window|document/
          }
        }
      })
    ]
  },

  // Plugins ----------------------------------------------
  plugins: [
    new CleanWebpackPlugin(),
    new MiniCssExtractPlugin({ filename: "[name].[contenthash].css" }),
    new WebpackManifestPlugin({ publicPath: "" }),
    new UpdateHashes(),
  ],

  // Rules ------------------------------------------------
  module: {
    rules: [
      {
        test: /\.s[ac]ss$/i,
        use: [
          MiniCssExtractPlugin.loader, // 4. Minify the CSS
          {
            loader: "css-loader",
            options: {
              url: false,
            }
          }, // 3. Turn CSS into JS
          { // 2. Run optimizations and processing with postcss
            loader: "postcss-loader",
            options: {
              postcssOptions: {
                plugins: [
                  require("postcss-hexrgba"),
                  require("postcss-flexbugs-fixes"),
                  require("autoprefixer"),
                  require("postcss-combine-media-query"),
                  require("postcss-media-queries-drop-redundant"),
                  require("postcss-sort-media-queries"),
                  require("postcss-merge-rules"),
                  require("cssnano")
                ]
              }
            }
          }, // 1. Turn sass into css
          {
            loader: "sass-loader",
            options: {
              // Prefer 'dart-sass'
              implementation: require('sass')
            }
          }
        ]
      }
    ]
  }
})