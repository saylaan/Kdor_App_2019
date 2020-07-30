module.exports = (sequelize, DataTypes) => {
    const ChatChamber = sequelize.define('ChatChamber', {
        id: {
            type: DataTypes.INTEGER,
            primaryKey: true
        },
        chamber: DataTypes.STRING,
        active: DataTypes.BOOLEAN
    }, {
        timestamps: true
    })
    return ChatChamber
}