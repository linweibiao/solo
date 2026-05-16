import {
	createRouter,
	createWebHashHistory
} from 'vue-router'
import login from '@/views/login.vue'
import index from '@/views/index.vue'
import HomeView from '@/views/HomeView.vue'
export const routes = [{
		path: '/login',
		name: 'login',
        meta: { title: '登录' },
		component: login
	},{
		path: '/',
		name: '首页',
        meta: { title: '首页' },
		component: index,
		children: [{
			path: '/',
			name: 'home',
			component: HomeView,
			meta: {
				affix: true,
                title: '首页'
			}
		}, {
			path: '/updatepassword',
			name: 'updatepassword',
            meta: { title: '修改密码' },
			component: () => import('../views/updatepassword.vue')
		}

		,{
			path: '/usersCenter',
			name: 'usersCenter',
            meta: { title: '管理员个人中心' },
			component: ()=>import('@/views/users/center')
		}
		,{
			path: '/diaoliaofenlei',
			name: 'diaoliaofenlei',
            meta: { title: '调料分类' },
			component: ()=>import('@/views/diaoliaofenlei/list')
		}
		,{
			path: '/syslog',
			name: 'syslog',
            meta: { title: '操作日志' },
			component: ()=>import('@/views/syslog/list')
		}
		,{
			path: '/storeup',
			name: 'storeup',
            meta: { title: '我的收藏' },
			component: ()=>import('@/views/storeup/list')
		}
        ,{
            path: '/menu',
            name: 'menu',
            meta: { title: '菜单权限管理' },
            component: ()=>import('@/views/menu_manage/list')
        }
		,{
			path: '/users',
			name: 'users',
            meta: { title: '管理员' },
			component: ()=>import('@/views/users/list')
		}
		,{
			path: '/chathelper',
			name: 'chathelper',
            meta: { title: '聊天助手' },
			component: ()=>import('@/views/chathelper/list')
		}
		,{
			path: '/yonghu',
			name: 'yonghu',
            meta: { title: '用户' },
			component: ()=>import('@/views/yonghu/list')
		}
		,{
			path: '/chat',
			name: 'chat',
            meta: { title: '客服聊天' },
			component: ()=>import('@/views/chat/list')
		}
		,{
			path: '/shicaixinxi',
			name: 'shicaixinxi',
            meta: { title: '食材信息' },
			component: ()=>import('@/views/shicaixinxi/list')
		}
		,{
			path: '/popupRemind',
			name: 'popupRemind',
            meta: { title: '弹窗提醒' },
			component: ()=>import('@/views/popupRemind/list')
		}
		,{
			path: '/shicaileibie',
			name: 'shicaileibie',
            meta: { title: '食材类别' },
			component: ()=>import('@/views/shicaileibie/list')
		}
		,{
			path: '/jiatingdiaoliao',
			name: 'jiatingdiaoliao',
            meta: { title: '家庭调料' },
			component: ()=>import('@/views/jiatingdiaoliao/list')
		}
		,{
			path: '/config',
			name: 'config',
            meta: { title: '轮播图' },
			component: ()=>import('@/views/config/list')
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
