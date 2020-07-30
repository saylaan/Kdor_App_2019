module.exports = (sequelize, DataTypes) => {
    const ChatMessage = sequelize.define('ChatMessage', {
        id: {
            type: DataTypes.INTEGER,
            primaryKey: true
        },
        username: DataTypes.STRING,
        date: DataTypes.DATE,
        message: DataTypes.STRING,
        chamber: DataTypes.STRING
    }, {
        timestamps: true
    })
    return ChatMessage
}