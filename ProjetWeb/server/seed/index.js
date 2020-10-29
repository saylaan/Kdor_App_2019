const {
    sequelize,
    User,
    Category,
    // Service,
    Settings
} = require('../src/models')


const users = require('./User/users.json')

const categories = require('./Category/categories.json')

const services = require('./Service/services.json')

const settings = require('./Settings/settings.json')

sequelize.sync({ force: true })
    .then(async function() {
        /* ####################################################################### */
        /* USER */
        await Promise.all(
            users.map(data => {
                User.create(data)
            })
        )

        /* ####################################################################### */
        /* CATEGORY */
        await Promise.all(
            categories.map(data => {
                Category.create(data)
            })
        )


        /* ####################################################################### */
        /* SETTINGS */
        await Promise.all(
            settings.map(data => {
                Settings.create(data)
            })
        )

        /* ####################################################################### */
        /* SERVICE */
        // await Promise.all(
        //         services.map(data => {
        //             Service.create(data)
        //         })
        //     )
        // await Promise.all(
        //     serviceusers.map(data => {
        //         ServiceUser.create(data)
        //     })
        // )
    })