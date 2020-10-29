module.exports = (sequelize, DataTypes) => {
    const UserPost = sequelize.define('UserPost', {
        createdAt: DataTypes.DATE,
        updatedAt: DataTypes.DATE,

        PostId: DataTypes.INTEGER,
        UserId: DataTypes.INTEGER
    }, {
        timestamps: true
    })
    return UserPost
}