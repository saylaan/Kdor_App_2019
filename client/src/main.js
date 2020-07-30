import NProgress from 'nprogress'
import io from 'socket.io-client'
import Vue from 'vue'
import axios from 'axios'
import VueAxios from 'vue-axios'
import linkExpander from './assets/js/linkExpander'
import App from './App'
import store from '@/store/store'
import { library } from '@fortawesome/fontawesome-svg-core'
import { FontAwesomeIcon } from '@fortawesome/vue-fontawesome'
import { faBell, faComment } from '@fortawesome/free-regular-svg-icons'
import {
    faBars,
    faPlus,
    faGrin,
    faLink,
    faCode,
    faTimes,
    faUnlockAlt,
    faReply,
    faHome,
    faTh,
    faExclamationCircle,
    faUserCircle,
    faThumbsUp,
    faComments,
    faUser,
    faCog,
    faLock,
    faCloudUploadAlt,
    faSearch,
    faChevronDown,
    faSortAmountUp,
    faSortAmountDown,
    faCheck,
    faQuoteRight,
    faMinus,
    faCaretUp,
    faCaretDown,
    faHeart
} from '@fortawesome/free-solid-svg-icons'

import Vuetify from 'vuetify'
import 'vuetify/dist/vuetify.min.css'
import { sync } from 'vuex-router-sync'
import router from './router'

window.onload = () => {
    let div = document.createElement('div');
    div.innerHTML =
        `<link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/highlight.js/9.10.0/styles/default.min.css">`;

    document.head.append(...div.children);
}

library.add(
    faBars, faPlus, faGrin, faLink, faCode,
    faTimes, faBell, faUnlockAlt, faReply, faHome,
    faTh, faExclamationCircle, faUserCircle, faThumbsUp,
    faComments, faUser, faCog, faLock, faCloudUploadAlt,
    faSearch, faChevronDown, faSortAmountUp, faSortAmountDown,
    faComment, faCheck, faQuoteRight, faMinus, faCaretUp, faCaretDown,
    faHeart
);
Vue.component('font-awesome-icon', FontAwesomeIcon);

Vue.config.productionTip = false

Vue.use(VueAxios, axios)
Vue.use(linkExpander)

Vue.use({
    install(Vue) {
        Vue.prototype.$socket = io();
    }
})

sync(store, router)

router.beforeEach((to, from, next) => {
    router.app.$store.commit('set404Page', false)

    //Do not change progress bar when scrolling through posts on a thread
    if (
        (to.name !== 'thread-post' && from.name !== 'thread-post') &&
        (!to.params.id || to.params.id !== from.params.id)
    ) {
        NProgress.start()
    }

    next()
})
router.afterEach(() => {
    NProgress.done()
})

Vue.filter('formatDate', function(value) {
    if (typeof value !== 'object') {
        value = new Date(value)
    }

    let sinceNow = new Date(new Date() - value)

    //Add leading zero if under 10
    function lz(num) {
        if (num < 10) {
            return '0' + num;
        } else {
            return '' + num;
        }
    }

    function p(word, num) {
        if (num === 1) {
            return word
        } else {
            return word + 's'
        }
    }

    //2 minutes
    if (sinceNow <= 1000 * 60 * 2) {
        return 'Just now'
    } else if (sinceNow <= 1000 * 60 * 60) {
        return sinceNow.getMinutes() + ' minutes ago'
    } else if (sinceNow <= 1000 * 60 * 60 * 24) {
        let hours = sinceNow.getHours()
        return hours + ' ' + p('hour', hours) + ' ago'
    } else if (sinceNow <= 1000 * 60 * 60 * 24 * 2) {
        let days = Math.floor(sinceNow / (1000 * 60 * 60 * 24))
        return days + ' ' + p('day', days) + ' ago at ' + value.toTimeString().slice(0, 5)
    } else {
        return (
            lz(value.getDate()) + '/' +
            lz(value.getMonth() + 1) + '/' +
            value.getUTCFullYear()
        );
    }
});

Vue.filter('stripTags', function(value) {
    let doc = new DOMParser().parseFromString(value, 'text/html')
    return doc.body.textContent || ''
});

Vue.filter('truncate', function(value, length) {
    if (value.length <= length) {
        return value
    } else {
        return value.slice(0, length) + '…'
    }
});
Vue.filter('truncateMid', function(value, length) {
    if (value.length <= length) {
        return value
    } else {
        let firstLen = Math.round(length / 2);
        let secondLen = length - firstLen;

        return value.slice(0, firstLen) + '…' + value.slice(value.length - secondLen, value.length)
    }
});

Vue.filter('pluralize', function(number, value) {
    if (number === 1) {
        return value
    } else {
        return value + 's'
    }
})

let cookieDict = document.cookie
    .split(';')
    .map(a => a.split('=').map(a => a.trim()))
    .map(a => {
        let k = a[0],
            v = a[1]
        return {
            [k]: v
        }
    })
    .reduce((combinedObj, o) => {
        let key = Object.keys(o)[0]
        combinedObj[key] = o[key]

        return combinedObj
    }, {})

let Root = new Vue({
    el: '#app',
    vuetify: new Vuetify(),
    router,
    store,
    render: h => h(App)
}).$mount('#app');

if (cookieDict.username) Root.$store.commit('setUsername', cookieDict.username)
if (cookieDict.admin === 'false') {
    Root.$store.commit('setAdmin', false)
} else if (cookieDict.admin === 'true') {
    Root.$store.commit('setAdmin', true)
}