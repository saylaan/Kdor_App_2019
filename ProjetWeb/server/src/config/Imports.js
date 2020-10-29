const express = require('express')
const bodyParser = require('body-parser') // process json data
const expressSession = require('express-session')
const cors = require('cors')
const morgan = require('morgan')
const config = require('./config')
const fs = require('fs')
const compression = require('compression')
const helmet = require('helmet')
const path = require('path')
const sockets = require('../lib/sockets')
const cookieSession = require('cookie-session');
const passport = require('passport')
const passportConf = require('../policies/passport')

const imports = {
    express: express,
    bodyParser: bodyParser,
    cors: cors,
    morgan: morgan,
    config: config,
    fs: fs,
    compression: compression,
    helmet: helmet,
    expressSession: expressSession,
    path: path,
    sockets: sockets,
    cookieSession: cookieSession,
    passport: passport,
    passportConf: passportConf
}

module.exports = imports