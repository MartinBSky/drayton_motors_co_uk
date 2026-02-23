const { merge } = require("webpack-merge"),
  common = require("./webpack.common"),
  path = require("path"),
  MiniCssExtractPlugin = require("mini-css-extract-plugin"),
  { CleanWebpackPlugin } = require("clean-webpack-plugin"),
  { WebpackManifestPlugin } = require("webpack-manifest-plugin"),
  { VueLoaderPlugin } = require("vue-loader"),
  CssMinimizerPlugin = require("css-minimizer-webpack-plugin"),
  TerserPlugin = require("terser-webpack-plugin"),
  HtmlWebpackPlugin = require("html-webpack-plugin"),
  ImportDistAssets = require("./lib/ImportDistAssets");

module.exports = merge(common, {
  mode: "production",
  target: "browserslist",

  entry: {
    bskels: "./src/js/app/bluesky-elements/index.js",
    jquery: "./src/jquery.js",
    fontawesome: "./src/fontawesome.js",
    vendor: "./src/vendor.js",
    bootstrap: {
      dependOn: "vendor",
      import: "./src/bootstrap.js",
    },
    main: {
      dependOn: "vendor",
      import: "./src/main.js",
    },
    hypersearch: {
        import: "./src/hypersearch/main.ts",
    },
    tinysearch: {
        import: "./src/hypersearch/widgets/tinySearch/widget.ts",
    },
  },

  output: {
    filename: "[name].[contenthash].js",
    chunkFilename: "[name].[contenthash].js",
    publicPath: "/dist/",
    path: path.resolve(__dirname, "../dist")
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
            'default',
            {
              discardComments: {
                removeAll: false,
                remove: function (comment) {
                  // Keep comments that start with "/*!"
                  if (/^!/.test(comment)) return false;
                  return true;
                }
              }
            }
          ]
        }
      }),
      // JS Minifier
      new TerserPlugin({
        parallel: true,
        terserOptions: {
          mangle: {
            keep_fnames: [
              /\$|window|document|/,
              'updateCount'
            ]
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
    new ImportDistAssets(),
    new HtmlWebpackPlugin({
      scriptLoading: "blocking",
      filename: "assets-jquery.aspx",
      publicPath: "/dist/",
      inject: false,
      chunks: [
        "jquery"
      ],
      minify: {
        collapseWhitespace: true,
        removeComments: true,
        removeRedundantAttributes: true,
        useShortDoctype: true
      },
      templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.headTags}${htmlWebpackPlugin.tags.bodyTags}`,
    }),
    new HtmlWebpackPlugin({
      filename: "assets-head.aspx",
      publicPath: "/dist/",
      inject: false,
      chunks: [
        "bskels",
        "vendor",
        "main",
        "bootstrap",
        "fontawesome"
      ],
      minify: {
        collapseWhitespace: true,
        removeComments: true,
        removeRedundantAttributes: true,
        useShortDoctype: true
      },
      templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.headTags}`,
    }),
    new HtmlWebpackPlugin({
      filename: "assets-foot.aspx",
      publicPath: "/dist/",
      inject: false,
      chunks: [
        "bskels",
        "fontawesome",
        "vendor",
        "bootstrap",
        "main"
      ],
      minify: {
        collapseWhitespace: true,
        removeComments: true,
        removeRedundantAttributes: true,
        useShortDoctype: true
      },
      templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.bodyTags}`,
    }),
    new VueLoaderPlugin(),
    new HtmlWebpackPlugin({
    filename: "assets-hypersearch.aspx",
    publicPath: "/dist/",
    inject: false,
    chunks: [
    "hypersearch",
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
    filename: "assets-tinysearch.aspx",
    publicPath: "/dist/",
    inject: false,
    chunks: [
    "tinysearch",
    ],
    minify: {
    collapseWhitespace: true,
    removeComments: true,
    removeRedundantAttributes: true,
    useShortDoctype: true,
    },
    templateContent: ({ htmlWebpackPlugin }) => `${htmlWebpackPlugin.tags.headTags}`,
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
        ],
      },
    ]
  }
})