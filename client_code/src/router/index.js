import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import toolUtil from '@/utils/toolUtil.js'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'syslogList',
			component: ()=>import('@/views/pages/syslog/list')
		}, {
			path: 'syslogDetail',
			component: ()=>import('@/views/pages/syslog/formModel')
		}, {
			path: 'syslogAdd',
			component: ()=>import('@/views/pages/syslog/formAdd')
		}
		, {
			path: 'yonghuList',
			component: ()=>import('@/views/pages/yonghu/list')
		}, {
			path: 'yonghuDetail',
			component: ()=>import('@/views/pages/yonghu/formModel')
		}, {
			path: 'yonghuAdd',
			component: ()=>import('@/views/pages/yonghu/formAdd')
		}
		, {
			path: 'yonghuCenter',
			component: ()=>import('@/views/pages/yonghu/center')
		}
		, {
			path: 'shicaileibieList',
			component: ()=>import('@/views/pages/shicaileibie/list')
		}, {
			path: 'shicaileibieDetail',
			component: ()=>import('@/views/pages/shicaileibie/formModel')
		}, {
			path: 'shicaileibieAdd',
			component: ()=>import('@/views/pages/shicaileibie/formAdd')
		}
		, {
			path: 'shicaixinxiList',
			component: ()=>import('@/views/pages/shicaixinxi/list')
		}, {
			path: 'shicaixinxiDetail',
			component: ()=>import('@/views/pages/shicaixinxi/formModel')
		}, {
			path: 'shicaixinxiAdd',
			component: ()=>import('@/views/pages/shicaixinxi/formAdd')
		}
        , {
            path: 'storeupList',
            component: ()=>import('@/views/pages/storeup/list')
        }
		, {
			path: 'chathelperList',
			component: ()=>import('@/views/pages/chathelper/list')
		}, {
			path: 'chathelperDetail',
			component: ()=>import('@/views/pages/chathelper/formModel')
		}, {
			path: 'chathelperAdd',
			component: ()=>import('@/views/pages/chathelper/formAdd')
		}
		, {
			path: 'diaoliaofenleiList',
			component: ()=>import('@/views/pages/diaoliaofenlei/list')
		}, {
			path: 'diaoliaofenleiDetail',
			component: ()=>import('@/views/pages/diaoliaofenlei/formModel')
		}, {
			path: 'diaoliaofenleiAdd',
			component: ()=>import('@/views/pages/diaoliaofenlei/formAdd')
		}
		, {
			path: 'jiatingdiaoliaoList',
			component: ()=>import('@/views/pages/jiatingdiaoliao/list')
		}, {
			path: 'jiatingdiaoliaoDetail',
			component: ()=>import('@/views/pages/jiatingdiaoliao/formModel')
		}, {
			path: 'jiatingdiaoliaoAdd',
			component: ()=>import('@/views/pages/jiatingdiaoliao/formAdd')
		}
		, {
			path: 'popupRemindList',
			component: ()=>import('@/views/pages/popupRemind/list')
		}, {
			path: 'popupRemindDetail',
			component: ()=>import('@/views/pages/popupRemind/formModel')
		}, {
			path: 'popupRemindAdd',
			component: ()=>import('@/views/pages/popupRemind/formAdd')
		}
		]
	},
	{
		path: '/login',
		component: ()=>import('../views/pages/login.vue')
	}
	,{
		path: '/yonghuRegister',
		component: ()=>import('@/views/pages/yonghu/register')
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})
const whiteList = ['/login', '/yonghuRegister']
router.beforeEach((to, from, next) => {
    const token = toolUtil.storageGet('frontToken')
    if (token) {
        next()
    } else {
        if (whiteList.includes(to.path)) {
            next()
        } else {
            next('/login')
        }
    }
})
// 全局后置钩子，路由跳转后执行
router.afterEach(() => {
    // 滚动到顶部
    window.scrollTo(0, 0)
})

export default router
