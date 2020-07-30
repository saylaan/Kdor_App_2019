const isAuthenticated = require('../../policies/isAuthenticated')
const ChatChamberController = require('../../controllers/Chat/ChatChamberController')

module.exports = (app) => {
    app.get('/chambers/index',
        isAuthenticated,
        ChatChamberController.index)
    app.post('/chambers/post',
        isAuthenticated,
        ChatChamberController.post)
}