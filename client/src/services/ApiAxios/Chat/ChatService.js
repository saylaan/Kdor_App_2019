import Api from '@/services/ApiAxios/Api'

export default {
    index(chamber) {
        return Api().get('chat/index', {
            params: {
                chamber: chamber
            }
        })
    },
    post(message) {
        return Api().post('chat/post', message)
    }
}