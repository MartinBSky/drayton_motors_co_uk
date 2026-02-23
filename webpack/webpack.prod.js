const { merge } = require("webpack-merge");
const path = require("path");
const MiniCssExtractPlugin = require("mini-css-extract-plugin");
const { CleanWebpackPlugin } = require("clean-webpack-plugin");
const { WebpackManifestPlugin } = require("webpack-manifest-plugin");
const CssMinimizerPlugin = require("css-minimizer-webpack-plugin");
const TerserPlugin = require("terser-webpack-plugin");
const HtmlWebpackPlugin = require("html-webpack-plugin");

const PostcssHexrgbaPlugin = require("postcss-hexrgba");
const PostcssFlexbugsFixesPlugin = require("postcss-flexbugs-fixes");
const AutoprefixerPlugin = require("autoprefixer");
const PostcssCombineMediaQueryPlugin = require("postcss-combine-media-query");
const PostcssMediaQueriesDropRedundantPlugin = require("postcss-media-queries-drop-redundant");
const PostcssSortMediaQueriesPlugin = require("postcss-sort-media-queries");
const PostcssMergeRulesPlugin = require("postcss-merge-rules");
const CssnanoPlugin = require("cssnano");

const Sass = require("sass");

const common = require("./webpack.common");
const ImportDistAssets = require("./lib/ImportDistAssets");

module.exports = merge(common, {
  mode: "production",
  target: "browserslist",

  entry: {
    jquery: "./src/jquery.js",
    vendor: "./src/vendor.js",
    bootstrap: {
      dependOn: "vendor",
      import: "./src/bootstrap.js",
    },
    main: {
      dependOn: "vendor",
      import: "./src/main.js",
    },
  },

  output: {
    filename: "[name].[contenthash].js",
    chunkFilename: "[name].[contenthash].js",
    publicPath: "",
    path: path.resolve(__dirname, "../dist"),
  },

  // Optimization -----------------------------------------
  optimization: {
    // splitChunks: {
    //   chunks: "all"
    // },
    minimize: true,
    // CSS Minifier
    minimizer: [
      new CssMinimizerPlugin({
        parallel: true,
        minimizerOptions: {
          preset: [
            "default",
            {
              discardComments: { removeAll: true },
            },
          ],
        },
      }),
      // JS Minifier
      new TerserPlugin({
        parallel: true,
        terserOptions: {
          mangle: {
            keep_fnames: [
              /\$|window|document|/,
              "updateCount",
            ],
          },
        },
      }),
    ],
  },

  // Plugins ----------------------------------------------
  plugins: [
    new CleanWebpackPlugin(),
    new MiniCssExtractPlugin({ filename: "[name].[contenthash].css" }),
    new WebpackManifestPlugin({ publicPath: "" }),
    new ImportDistAssets(),
    new HtmlWebpackPlugin({
      scriptLoading: "blocking",
      filename: "assets-jquery.aspx",
      publicPath: "/dist/",
      inject: false,
      chunks: [
        "jquery",
      ],
      minify: {
        collapseWhitespace: true,
        removeComments: true,
        removeRedundantAttributes: true,
        useShortDoctype: true,
      },
      templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.headTags}${htmlWebpackPlugin.tags.bodyTags}`,
    }),
    new HtmlWebpackPlugin({
      filename: "assets-head.aspx",
      publicPath: "/dist/",
      inject: false,
      excludeChunks: [
        "jquery",
      ],
      minify: {
        collapseWhitespace: true,
        removeComments: true,
        removeRedundantAttributes: true,
        useShortDoctype: true,
      },
      templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.headTags}`,
    }),
    new HtmlWebpackPlugin({
      filename: "assets-foot.aspx",
      publicPath: "/dist/",
      inject: false,
      excludeChunks: [
        "jquery",
      ],
      minify: {
        collapseWhitespace: true,
        removeComments: true,
        removeRedundantAttributes: true,
        useShortDoctype: true,
      },
      templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.bodyTags}`,
    }),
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
            },
          }, // 3. Turn CSS into JS
          { // 2. Run optimizations and processing with postcss
            loader: "postcss-loader",
            options: {
              postcssOptions: {
                plugins: [
                  AutoprefixerPlugin,
                  PostcssHexrgbaPlugin,
                  PostcssFlexbugsFixesPlugin,
                  PostcssCombineMediaQueryPlugin,
                  PostcssMediaQueriesDropRedundantPlugin,
                  PostcssSortMediaQueriesPlugin,
                  PostcssMergeRulesPlugin,
                  CssnanoPlugin,
                ],
              },
            },
          }, // 1. Turn sass into css
          {
            loader: "sass-loader",
            options: {
              // Prefer 'dart-sass'
              implementation: Sass,
            },
          },
        ],
      },
    ],
  },
});
