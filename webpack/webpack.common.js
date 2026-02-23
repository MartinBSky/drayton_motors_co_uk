const path = require("path");

module.exports = {
  // Aliases ----------------------------------------------
  resolve: {
    fallback: {
      vm: false,
    },
    extensions: ["*", ".js", ".vue", ".json", ".tsx", ".ts", ".js", ".css", ".scss"],
    alias: {
      vue: "vue/dist/vue.esm-bundler.js",
      "@components": path.resolve(__dirname, "../src/hypersearch/components"),
      "@utils": path.resolve(__dirname, "../src/hypersearch/common/utils"),
      "@assets": path.resolve(__dirname, "../src/hypersearch/assets"),
      "@cfg": path.resolve(__dirname, "../src/hypersearch/config"),
      "@services": path.resolve(__dirname, "../src/hypersearch/services"),
      "@ts-types": path.resolve(__dirname, "../src/hypersearch/@types"),
      "@scss": path.resolve(__dirname, "../src/scss"),
    },
  },
  // Rules ------------------------------------------------
  module: {
    rules: [
      {
        test: /\.js$/,
        use: {
          loader: "babel-loader",
          options: {
            presets: [
              ["@babel/preset-env", { targets: { node: "12" } }],
            ],
          },
        },
      },
      {
        test: /(woff(2)?|ttf|otf|eot|svg)(\?v=\d+\.\d+\.\d+)?$/,
        use: [
          {
            loader: "file-loader",
            options: {
              name: "[name].[contenthash].[ext]",
              outputPath: "fonts/",
            },
          },
        ],
      },
      {
        test: /\.(png|jpe?g|webp|gif)$/i,
        use: [
          {
            loader: "file-loader",
          },
        ],
      },
      {
        test: /\.tsx?$/,
        loader: "ts-loader",
        options: {
          appendTsSuffixTo: [/\.vue$/],
        },
        exclude: /node_modules/,
      },
      {
        test: /\.vue$/,
        loader: "vue-loader",
      },
    ],
  },
};
