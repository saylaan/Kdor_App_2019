import Vue from 'vue'
import Router from 'vue-router'

import Home from '@/components/Main/Home'
import Chat from '@/components/Chat/Index'

import Index from '@/components/routes/Index'
import P from '@/components/routes/P'
import Start from '@/components/routes/Start'
import Thread from '@/components/routes/Thread'
import ThreadNew from '@/components/routes/ThreadNew'

import Search from '@/components/routes/Search'
import SearchUsersThreads from '@/components/routes/SearchUsersThreads'

import User from '@/components/routes/User'
import UserPosts from '@/components/routes/UserPosts'
import UserThreads from '@/components/routes/UserThreads'

import Settings from '@/components/routes/Settings'
import SettingsGeneral from '@/components/routes/SettingsGeneral'
import SettingsAccount from '@/components/routes/SettingsAccount'

import Admin from '@/components/routes/Admin'
import AdminDashboard from '@/components/routes/AdminDashboard'
import AdminModerationReports from '@/components/routes/AdminModerationReports'
import AdminModerationBannedUsers from '@/components/routes/AdminModerationBannedUsers'
import AdminGeneral from '@/components/routes/AdminGeneral'
import AdminUsers from '@/components/routes/AdminUsers'

import NotFound from '@/components/routes/NotFound'

Vue.use(Router)

export default new Router({
    hashbang: false,
    hash: false,
    mode: 'history',
    routes: [
        { path: '/', redirect: '/category/all' },
        { path: '/category/:category', component: Index },
        { path: '/p/:id', component: P },
        { path: '/start', component: Start },
        { path: '/thread/:slug/:id', component: Thread },
        { path: '/thread/:slug/:id/:post_number', name: 'thread-post', component: Thread },
        { path: '/thread/new', component: ThreadNew },
        { path: '/search/:q', component: Search },
        { path: '/search/users/:q', component: SearchUsersThreads, name: 'search/users' },
        { path: '/search/threads/:q', component: SearchUsersThreads, name: 'search/threads' },
        {
            path: '/user/:username',
            redirect: '/user/:username/posts',
            component: User,
            children: [
                { path: 'posts', component: UserPosts },
                { path: 'threads', component: UserThreads }
            ]
        },
        {
            path: '/settings',
            redirect: '/settings/general',
            component: Settings,
            children: [
                { path: 'general', component: SettingsGeneral },
                { path: 'account', component: SettingsAccount }
            ]
        },
        {
            path: '/admin',
            redirect: '/admin/dashboard',
            component: Admin,
            children: [
                { path: 'dashboard', component: AdminDashboard },
                { path: 'general', component: AdminGeneral },
                { path: 'users', component: AdminUsers },
                { path: 'moderation', redirect: '/admin/moderation/reports' },
                { path: 'moderation/reports', component: AdminModerationReports },
                { path: 'moderation/bans', component: AdminModerationBannedUsers }
            ]
        },
        { path: '*', component: NotFound },
        // {
        //     path: '/',
        //     name: 'home',
        //     component: Home
        // },
        { path: '/chat', name: 'chat', component: Chat }
    ]
})