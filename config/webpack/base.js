const { generateWebpackConfig, merge } = require('shakapacker')

const customConfig = {
  resolve: {
    extensions: ['.css', '.scss']
  }
}

module.exports = merge(generateWebpackConfig(), customConfig)
