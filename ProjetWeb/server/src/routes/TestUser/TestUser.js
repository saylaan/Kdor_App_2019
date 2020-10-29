const TestUserController = require('../../controllers/TestUser/TestUserController')
const isAuthenticated = require('../../policies/isAuthenticated')

module.exports = (app) => {
    app.get('/users',
        isAuthenticated,
        TestUserController.index)
    app.get('/users/:userId',
        isAuthenticated,
        TestUserController.getUser)
    app.post('/users',
        isAuthenticated,
        TestUserController.post)
    app.delete('/users/:userId',
        isAuthenticated,
        TestUserController.delete)
    app.put('/users/:userId',
        isAuthenticated,
        TestUserController.put)
}