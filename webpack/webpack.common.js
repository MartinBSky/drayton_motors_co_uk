module.exports = {
  mode: "development",
  entry: {
    main: "./src/index.js"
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
              "@babel/preset-react",
              ["@babel/preset-env", { targets: { node: "12" } }]
            ]
          }
        },
      },
      {
        test: /(woff(2)?|ttf|otf|eot|svg)(\?v=\d+\.\d+\.\d+)?$/,
        use: 'ignore-loader'
      },
      {
        test: /\.(png|jpe?g|webp|gif|svg|)$/i,
        use: [
          {
            loader: 'file-loader',
          },
        ],
      },
    ],
  },
};