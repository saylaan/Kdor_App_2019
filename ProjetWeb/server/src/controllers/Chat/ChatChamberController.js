const { ChatChamber } = require('../../models')

module.exports = {
    async index(_req, res) {
        try {
            let chambers = await ChatChamber.findAll();
            res.send(chambers)
        } catch (err) {
            console.log(err)
            res.status(500).send({
                err: 'An error has occured while trying to fetch all the chat chambers'
            })
        }
    },
    async post(req, res) {
        try {
            const newChamber = {
                chamber: req.body.chamber,
                active: true
            }
            const chamber = await ChatChamber.create(newChamber)
            res.status(201).send(newChamber)
        } catch (err) {
            console.log(err)
            res.status(500).send({
                err: "Couldn't create the new chat chamber"
            })
        }
    },
    // async put(req, res) {
    // },
    // async delete(req, res) {
    // },
}