module.exports = (sequelize, DataTypes) => {
    const UserIp = sequelize.define('UserIp', {
        createdAt: DataTypes.DATE,
        updatedAt: DataTypes.DATE,

        IpId: DataTypes.INTEGER,
        UserId: DataTypes.INTEGER
    }, {
        timestamps: true
    })
    return UserIp
}