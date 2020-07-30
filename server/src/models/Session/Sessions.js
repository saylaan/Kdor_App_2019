module.exports = (sequelize, DataTypes) => {
    const Sessions = sequelize.define('Sessions', {
        createdAt: DataTypes.DATE,
        updatedAt: DataTypes.DATE,

        sid: {
            type: DataTypes.STRING(32),
            primaryKey: true
        },
        expires: DataTypes.DATE,
        data: DataTypes.TEXT
    }, {
        timestamps: true
    })
    return Sessions
}