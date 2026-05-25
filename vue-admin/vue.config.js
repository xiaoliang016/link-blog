module.exports = {
    devServer: {
        port: 9091,
        host: '0.0.0.0',
        public: 'localhost:9091',
        disableHostCheck: true,
        proxy: {
            '/api': {
                target: 'http://localhost:8088/',
                changeOrigin: true,
                pathRewrite: {
                    '/api': ''
                }
            }
        }
    },
}
