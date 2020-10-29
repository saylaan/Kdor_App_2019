const isAuthenticated = require('../../policies/isAuthenticated')
const ChatController = require('../../controllers/Chat/ChatController')

module.exports = (app) => {
    app.get('/chat/index',
        isAuthenticated,
        ChatController.index)
    app.post('/chat/post',
        isAuthenticated,
        ChatController.post)
}