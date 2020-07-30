let sharp = require('sharp')

module.exports = (sequelize, DataTypes) => {
    const ProfilePicture = sequelize.define('ProfilePicture', {
        id: {
            type: DataTypes.INTEGER,
            primaryKey: true,
            autoIncrement: true
        },
        createdAt: DataTypes.DATE,
        updatedAt: DataTypes.DATE,
        type: DataTypes.STRING,
        file: DataTypes.BLOB('long'),
        mimetype: DataTypes.STRING,
        UserId: DataTypes.INTEGER
    }, {
        classMethods: {
            associate(models) {
                ProfilePicture.belongsTo(models.User)
            }
        },
        hooks: {
            beforeUpdate(profilePicture, options, cb) {
                sharp(profilePicture.file)
                    .resize(300, 300, { fit: 'cover' })
                    .toBuffer((err, buff) => {
                        profilePicture.file = buff

                        cb(err || null, options)
                    })
            }
        }
    })

    return ProfilePicture
}