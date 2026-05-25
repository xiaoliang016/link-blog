module.exports = {
    transpileDependencies: ["vuetify"],
    configureWebpack: {
        resolve: {
            fallback: {
                timers: require.resolve("timers-browserify"),
            },
        },
    },
    devServer: {
        host: '0.0.0.0',
        port: 80,
        proxy: {
            "/api": {
                target: "http://localhost:8088",
                changeOrigin: true,
                pathRewrite: {
                    "^/api": ""
                }
            }
        },
        allowedHosts: 'all',
        client: {
            webSocketURL: 'ws://localhost:80/ws'
        }
    },
    lintOnSave: false
};
