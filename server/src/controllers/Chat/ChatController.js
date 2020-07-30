const { ChatMessage } = require('../../models')

module.exports = {
    async index(req, res) {
        try {
            const chamber = req.query.chamber 
            chatMessages = await ChatMessage.findAll({
                where: {
                    chamber: chamber
                },
                limit: 20
            })
            res.send(chatMessages)
        } catch (err) {
            console.log(err)
            res.status(500).send({
                err: 'An error has occured while trying to fetch all the chat messages'
            })
        }
    },
    async post(req, res) {
        try {
            const newChatMessage = {
                username: req.body.username,
                date: Date.now(),
                message: req.body.message,
                chamber: req.body.chamber,
            }
            const chatMessage = await ChatMessage.create(newChatMessage)
            res.status(201).send(chatMessage)
        } catch (err) {
            console.log(err)
            res.status(500).send({
                error: 'The message couldn\'t be sent'
            })
        }
    }
}