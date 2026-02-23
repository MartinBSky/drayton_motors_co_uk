const IncFilesInterface = require("./IncFilesInterface")

class ImportDistAssets {
	incFiles = new IncFilesInterface();

	apply(compiler) {
		// When starting watch
		compiler.hooks.done.tap("Updating js bundle reference", () => {

			// Import assets-head in inc/head/webpack.aspx
			this.incFiles.writeFile(
				'head',
				'webpack',
				'<!--#include file = "/dist/assets-jquery.aspx" --><!--#include file = "/dist/assets-head.aspx" -->'
			)
			
			// Import assets-head in inc/footer/webpack.aspx
			this.incFiles.writeFile(
				'foot',
				'webpack',
				'<!--#include file = "/dist/assets-foot.aspx" -->'
			)

			// Import assets-head in inc/head/hypersearch.aspx
			this.incFiles.writeFile(
				'head',
				'hypersearch',
				'<!--#include file = "/dist/assets-hypersearch.aspx" -->'
			)

			// Import assets-head in inc/head/hypersearch.aspx
			this.incFiles.writeFile(
				'head',
				'tinysearch',
				'<!--#include file = "/dist/assets-tinysearch.aspx" -->'
			)

		})
	}
}

module.exports = ImportDistAssets