const { webpackConfig, merge } = require('shakapacker')
const customConfig = {
  resolve: {
    extensions: ['.css', '.scss']
  }
}

module.exports = merge(webpackConfig, customConfig)
