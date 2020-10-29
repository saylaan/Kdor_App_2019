import Api from '@/services/ApiAxios/Api'

export default {
    index() {
        return Api().get('chambers/index')
    },
    post(chamber) {
        return Api().post('chambers/post', chamber)
    }
}