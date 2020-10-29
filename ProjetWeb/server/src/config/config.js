const path = require('path')

module.exports = { // basic config for the server
    port: process.env.PORT || 8081,
    sessionSecret: process.env.SESSION_SECRET || 'session secret',
    db: { // maybe i should use mysql instead
        database: process.env.DB_NAME || 'tabtracker', // name of DB
        user: process.env.DB_USER || 'tabtracker',
        password: process.env.DB_PASS || 'tabtracker',
        options: {
            dialect: process.env.DIALECT || 'sqlite', // tell what kind of db we are going to be connect to
            host: process.env.HOST || 'localhost',
            storage: path.resolve(__dirname, '../../tabtracker.sqlite') // give the path to find the .sqlite
        }
    },
    url: {
        callbackGoogle: process.env.CALLBACK_GOOGLE || '/auth/google/callback',
    },
    authentication: {
        jwtSecret: process.env.JWT_SECRET || 'secret',
        googleClientId: process.env.GOOGLE_CLIENT_ID || '196579897709-rp0b1meejl9ostod8k3gdr8arb6hj8vv.apps.googleusercontent.com',
        googleSecret: process.env.GOOGLE_SECRET || 'yEM9BuqtS3HOS5D1sGfWob9W',
        cookieKey: process.env.COOKIE_KEY || 'secret'
    }
}