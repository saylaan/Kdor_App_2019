/* ####################################################################### */
/* SERVER EXPRESS USE */
const { sequelize } = require('./models') // models folder with index.js file who return a sequelize obj
const imports = require('./config/imports') // all import for the app
const passportConf = require('./policies/passport')
    /* ####################################################################### */

/* ####################################################################### */
/* SERVER EXPRESS USE */
const app = imports.express() //link express to app

console.log(`Server working... ${imports.config.port}`)

//Middle-ware
const SequelizeStore = require('connect-session-sequelize')(imports.expressSession.Store)

const session = imports.expressSession({
    secret: imports.config.sessionSecret,
    resave: true,
    saveUninitialized: true,
    cookie: {},
    store: new SequelizeStore({ db: sequelize })
})

if (process.env.NODE_ENV === 'production') {
    app.set('trust proxy', 1);
    session.cookie.secure = true
}

app.use(imports.helmet())
app.use(imports.compression())
app.use(imports.bodyParser.json({ limit: '5mb' }))
app.use(imports.bodyParser.urlencoded({ extended: true }))
app.use(session)
app.use(require('./lib/errorHandler'))

// app.use(imports.cookieSession({
//     maxAge: 24 * 60 * 60 * 1000,
//     keys: [imports.config.authentication.cookieKey]
// }))

if (process.env.NODE_ENV !== 'test' && process.env.NODE_ENV !== 'production') {
    app.use(require('morgan')('dev'))
}

// app.use(imports.morgan('combined')) // morgan doc -> print out log;
/* ####################################################################### */

/* ####################################################################### */
/* ROUTE */
require('./routes')(app) // attach all the different endpoint to the apps
app.use('/api/v1/user', require('./controllers/UserController'))
app.use('/api/v1/admin_token', require('./controllers/AdminTokenController'))
app.use('/api/v1/category', require('./controllers/CategoryController'))
app.use('/api/v1/thread', require('./controllers/ThreadController'))
app.use('/api/v1/notification', require('./controllers/NotificationController'))
app.use('/api/v1/post', require('./controllers/PostController'))
app.use('/api/v1/settings', require('./controllers/SettingsController'))
app.use('/api/v1/report', require('./controllers/ReportController'))
app.use('/api/v1/ban', require('./controllers/BanController'))
app.use('/api/v1/search', require('./controllers/SearchController'))
app.use('/api/v1/log', require('./controllers/LogController'))
app.use('/api/v1/poll', require('./controllers/PollController'))
app.use('/api/v1/link_preview', require('./controllers/LinkPreviewController'))
    /* ####################################################################### */

app.use('/static', imports.express.static(imports.path.join(__dirname, 'frontend', 'dist')))
app.get('*', (req, res) => {
    res.sendFile(path.join(__dirname, 'frontend', 'dist', 'index.html'))
})

/* ####################################################################### */
/* SERVER LISTEN */
sequelize.sync() // sync sequelize with the server {force : true} = deleting all data
    .then(() => {
        // app.listen(imports.config.port)
        let server = app.listen(imports.config.port, () => {
            console.log('Listening on ' + imports.config.port)

            app.locals.appStarted = true
            app.emit('appStarted')
        })
        console.log('####################### END INIT DB #######################\n\n')
        console.log(`Server started on port ${imports.config.port}... let's start working...`)
        imports.sockets.init(app, server, session)
    })
    /* ####################################################################### */