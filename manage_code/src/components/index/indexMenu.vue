<template>
	<div class="menu_wrapper" :class="{'menu_wrapper_collapse':collapse}">
		<el-menu :default-openeds="[]" :unique-opened="true" :default-active="menuIndex" class="menu_view"
				 mode="horizontal"  ellipsis :ellipsis-icon="MoreFilled">
			<el-menu-item class="first-item" index="/" @click="menuHandler('')">
				<i class="iconfont icon-zhuye2"></i>
				<span>首页</span>
			</el-menu-item>
			<template v-for=" (item,index) in menuList.backMenu" :key="item.menu">
				<el-sub-menu class="first-item" :index="item.menu" popper-class="menu_popper">
					<template #title>
						<i class="iconfont" :class="item.fontClass"></i>
						<span>{{ item.menu }}</span>
					</template>
					<el-menu-item class="second-item" v-for=" (child,sort) in item.child" :key="sort"
						:index="getPath(child.classname||child.tableName,child.menuJump)"
						@click="menuHandler(child.classname||child.tableName,child.menuJump)">{{ child.menu }}
					</el-menu-item>
				</el-sub-menu>
			</template>
		</el-menu>
	</div>
</template>

<script setup>
	import menu from '@/utils/menu'
	import {
		ref,
		toRefs,
		getCurrentInstance,
		nextTick,
        watch
	} from 'vue';
	import { useStore } from 'vuex'
	const store = useStore()
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	//props
	const props = defineProps({
		collapse: Boolean
	})
	const {
		collapse
	} = toRefs(props)
	//data
	const menuList = ref([])
	const role = ref('')
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	const init = () => {
		const menus = menu.list()
		if (menus) {
			menuList.value = menus
		}
		role.value = context?.$toolUtil.storageGet('role')

		for (let i = 0; i < menuList.value.length; i++) {
			if (menuList.value[i].roleName == role.value) {
				menuList.value = menuList.value[i];
				break;
			}
		}
	}
    // 默认菜单index
    const menuIndex = ref('')
    watch(() => context.$router.currentRoute.value,(value, oldValue) => {
        menuIndex.value = decodeURIComponent(value.fullPath)
    },{
        immediate:true
    })
	const getPath = (name,menuJump) => {
        if(name == 'center'){
            return `/${role.value}Center`
        }else if(name == 'storeup'){
            return `/storeup?type=${menuJump}`
        }else if(name == 'exampaper' && menuJump == '12'){
            return '/exampaperlist'
        }else if(name == 'examrecord' && menuJump == '22'){
            return '/examfailrecord'
        }else{
            return `/${name}${menuJump?'?menuJump='+menuJump:''}`
        }
	}
    const menuHandler = (name,menuJump) => {
        let url = getPath(name,menuJump)
        context.$router.push(url)
    }
	init()
</script>

<style>
ul.el-menu.el-menu--horizontal.menu_view {
    border-top: 1px solid #f0f0f0;
    font-size: 16px;
    line-height: 50px;
    height: 50px;
}

.first-item {
    position: relative;
}

.is-active.first-item {
    background: var(--theme-light4);
}


.el-menu--horizontal>.el-menu-item.is-active,.el-menu--horizontal>.el-sub-menu.is-active .el-sub-menu__title {
    color: #555!important;
    font-size: inherit;
}

.el-menu--horizontal .el-menu-item:not(.is-disabled):focus, .el-menu--horizontal .el-menu-item:not(.is-disabled):hover {
    background: var(--theme-light4);
}

.el-menu-item {
    line-height: inherit;
}

.first-item:hover {
    top: -1px;
}

.menu_wrapper {
    --el-menu-bg-color: none;
    --el-menu-active-color: var(--theme-dark);
}
</style>