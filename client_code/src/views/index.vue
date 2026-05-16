<template>
	<div id="index" class="main-containers">
        <div class="index_top">
<div class="top-header">
    <div class="projectName">{{projectName}}</div>



				<div class="chat" style="cursor: pointer;position: relative;" @click="chatClick">
					<i class="iconfont icon-xiaoxi4"></i>
					<span>客服聊天</span>
                    <div class="chat-badge" v-if="unread.length">
                        {{unread.length}}
                    </div>
				</div>


				<el-button v-if="!Token" class="login" @click="loginClick">
                    <el-icon><User/></el-icon>登录
				</el-button>

				<div class="user" v-if="Token">
					<el-dropdown class="avatar-container" trigger="hover">
						<div class="avatar-wrapper">
							<img class="user-avatar" :src="store.getters['user/avatar']" style="width: 50px">
							<div class="nickname">{{store.getters['user/showName']}}</div>
							<el-icon class="el-icon-arrow-down">
								<arrow-down />
							</el-icon>
						</div>
						<template #dropdown>
							<el-dropdown-menu class="user-dropDown" slot="dropdown">
								<el-dropdown-item @click="menuHandler('center')" class="center">
									<span>个人中心</span>
								</el-dropdown-item>
								<el-dropdown-item @click="loginOut" class="loginOut">
									<span>退出登录</span>
								</el-dropdown-item>
							</el-dropdown-menu>
						</template>
					</el-dropdown>
				</div>

</div>
            <div class="menu-wrapper">
                <el-scrollbar wrap-class="scrollbar-wrapper" class="menu_scrollbar">
                    <el-menu :unique-opened="true" :default-active="menuIndex"
                         class="menu_view" mode="horizontal" @select="menuChange"
                         :key="menuIndex"  :ellipsis="false">
                        <el-menu-item class="first-item" index="/index/home" @click="menuHandler('/')">
                            <i class="iconfont icon-zhuye2"></i>
                            <template #title>
                                <span>首页</span>
                            </template>
                        </el-menu-item>
                        <template v-for="(menu,index) in menuList" :key="menu.menu">
                            <el-sub-menu v-if="menu.child.length>1" :index="menu.name" class="first-item" :teleported="true">
                                <template #title>
                                    <i class="iconfont" :class="menu.icon"></i>
                                    <span>{{ menu.name }}</span>
                                </template>
                                <el-menu-item class="second-item" v-for=" (child,index1) in menu.child" :key="index1"
                                              :index="child.url" @click="menuHandler(child.url)">{{ child.name }}
                                </el-menu-item>
                            </el-sub-menu>
                            <el-menu-item v-else-if="menu.child[0].url=='chat'" index="chat" class="first-item" @click="chatClick">
                                <i class="iconfont" :class="menu.icon"></i>
                                <template #title>
                                    <span>{{menu.name}}</span>
                                </template>
                            </el-menu-item>
                            <el-menu-item v-else :index="menu.child[0].url" class="first-item" @click="menuHandler(menu.child[0].url)">
                                <i class="iconfont" :class="menu.icon"></i>
                                <template #title>
                                    <span>{{menu.child[0].name}}</span>
                                </template>
                            </el-menu-item>
                        </template>
                    </el-menu>
                </el-scrollbar>
            </div>

			<div class="rotation_view" >
				<mySwiper :type="3" :data="rotationList" :autoHeight="false" :autoplay="true"
					:loop="false" :navigation="false" :pagination="true"
					paginationType="2" :scrollbar="false" slidesPerView="1"
					spaceBetween="20" :centeredSlides="false"
					:freeMode="false" effectType="0"
					direction="horizontal">
					<template #default="scope">
						<img :src="scope.row.value?baseUrl + scope.row.value:''" @click="carouselClick(scope.row.url)">
					</template>
				</mySwiper>
			</div>

        </div>
		<el-scrollbar class="contain_view body-containers">
			<router-view :key="routerKey"/>
			<el-backtop :right="100" :bottom="100" />
			<div class="bottom_view ql-snow ql-editor">
                
			</div>
		</el-scrollbar>
		<el-dialog v-model="chatVisible" title="客服聊天" width="70%" destroy-on-close @close="chatClose" class="chat-dialog">
			<div class="chat_view">
				<div class="chat-content">
					<div class="chat-item" :key="item.id" v-for="(item,index) in chatList">
						<div class="chat_time" v-if="item.showTime">{{item.addtime}}</div>
						<div v-if="item.ask" class="right-content">
                            <div class="user">
                                <span>{{store.getters['user/username']}}</span>
                                <img :src="store.getters['user/avatar']" style="width: 50px;height: 50px;">
                            </div>
                            <div class="content">
                                <el-alert v-if="item.type==1" class="text-content" :title="item.ask" :closable="false"
                                          type="success"></el-alert>
                                <el-image v-else-if="item.type==2" :src="baseUrl + item.ask"
                                          class="chat_img" fit="scale-down"
                                          :preview-src-list="[baseUrl + item.ask]"></el-image>
                                <video v-else-if="item.type==3" controls style="width: 200px;height: 160px">
                                    <source  :src="baseUrl + item.ask">
                                </video>
                                <audio v-else-if="item.type==5" controls style="height: 40px;">
                                    <source :src="baseUrl + item.content">
                                </audio>
                                <div v-else @click="downloadFile(item.content)" class="chat-file"
                                     style="display: flex;align-items: center;gap: 10px;border: 1px solid #999;padding: 10px;cursor: pointer;">
                                    <el-icon style="font-size: 30px;"><Document /></el-icon><span>点击下载</span>
                                </div>
                            </div>
						</div>
						<div v-else class="left-content">
                            <div class="user">
                                <span>在线客服</span>
                                <img src="@/assets/service_avatar.webp" style="width: 50px;height: 50px;">
                            </div>
                            <div class="content">
                                <el-alert v-if="item.type==1" class="text-content" :title="item.reply" :closable="false"
                                          type="warning"></el-alert>
                                <el-image v-else-if="item.type==2" :src="baseUrl + item.reply"
                                          class="chat_img" fit="scale-down"
                                          :preview-src-list="[baseUrl + item.reply]"></el-image>
                                <video v-else-if="item.type==3" controls style="width: 200px;height: 160px">
                                    <source  :src="baseUrl + item.reply">
                                </video>
                                <audio v-else-if="item.type==5" controls style="height: 40px;">
                                    <source :src="baseUrl + item.content">
                                </audio>
                                <div v-else @click="downloadFile(item.content)" class="chat-file"
                                     style="display: flex;align-items: center;gap: 10px;border: 1px solid #999;padding: 10px;cursor: pointer;">
                                    <el-icon style="font-size: 30px;"><Document /></el-icon><span>点击下载</span>
                                </div>
                            </div>
						</div>
						<div class="clear-float"></div>
					</div>
                    <div v-if="askType==1&&aiLoading" style="text-align: center;color: #999">AI思考中...</div>
				</div>
                <div class="input_box">
                    <div class="actionBar">
                        <el-popover
                            title="表情"
                            width="auto"
                            trigger="click"
                            placement="top"
                        >
                            <template #reference>
                                <i class="iconfont icon-xiaolian expression-icon-btn" style="font-size: 24px;"></i>
                            </template>
                            <template #default>
                                <Picker
                                    :data="emojiIndex"
                                    :emojiSize="24"
                                    :showPreview="showEmoji"
                                    :infiniteScroll="false"
                                    set="apple"
                                    @select="handleEmoji"
                                    :showSearch="false"
                                    :i18n="emojiI18n"
                                />
                            </template>
                        </el-popover>
                        <el-upload class="upload" :action="action" :on-success="uploadSuccess"
                                   :show-file-list="false" accept="image/*,.mp4,.mp3">
                            <el-icon style="font-size: 28px"><FolderAdd /></el-icon>
                        </el-upload>
                    </div>
                    <div class="input-row">
                        <el-input class="textarea" type="textarea" v-model="chatForm.ask"></el-input>
                    </div>
                    <div class="send-box">
					    <el-button class="change_btn" @click="askType=askType==1?2:1">{{askType==1?'智能回复':'人工回复'}}</el-button>
                        <el-button class="send" type="primary" @click="addChat">发送</el-button>
                    </div>
                </div>
			</div>
		</el-dialog>
        <el-dialog v-model="remindVisibie" :title="remindForm.title" append-to-body width="60%">
            <div v-html="remindForm.content"></div>
        </el-dialog>
	</div>
</template>
<script setup>
	import menu from '@/utils/menu'
	import axios from 'axios'
    const moment = window.moment
	import {
		ref,
		onBeforeUnmount,
        onMounted,
		getCurrentInstance,
		nextTick,
		computed,
		watch,
        provide
	} from 'vue';
	import {
		useRouter,
		useRoute
	} from 'vue-router';
	import {
		useStore
	} from 'vuex';
	const store = useStore()
	const router = useRouter()
	const route = useRoute();
	const context = getCurrentInstance()?.appContext.config.globalProperties;
    const baseUrl = ref(context.$config.url)
    const projectName = ref(`基于Python的家庭调料品与食材时效提醒的设计与实现`)
	const Token = ref('')
	if(localStorage.getItem('frontToken') && !store.getters['user/session'].id){
		store.dispatch('user/getSession')
	}
	onBeforeUnmount(() => {
        clearInterval(chatTimer.value)
        clearTimeout(timesAll.value)
        clearTimeout(timesOnce.value)
        context.$notify.closeAll()
	})
	// 获取默认菜单index
	const setMenuIndex = (path)=>{
        if(path){
            menuIndex.value = path.replace('Detail','List')
        }else{
            menuIndex.value = ''
        }
	}
	// 默认菜单index
	const menuIndex = ref('')
    const routerKey = ref(Math.random())
	watch(() => router.currentRoute.value,(value, oldValue) => {
		Token.value = context?.$toolUtil.storageGet('frontToken')
        if(value.path==oldValue?.path){
            //改变路由query时重新加载router-view
            routerKey.value = Math.random()
        }
        if(value.query.centerType){
            setMenuIndex()
        }else{
            setMenuIndex(value.path)
        }
	},{
		immediate:true
	})
	const init = () => {
		// 获取菜单
		getMenu()
		// 赋值token
		Token.value = context?.$toolUtil.storageGet('frontToken')
		// 轮播图
		getRotationList()
		if(Token.value){
			getSession()
            getRecommendAll()
            getRecommendOnce()
		}
	}
	// 切换菜单保存index
	const menuChange = (e)=>{
		if(e=='chat')return
	}
	// 轮播图
	const rotationList = ref([])
	const getRotationList = () => {
		context?.$http({
			url: 'config/list',
			method: 'get',
			params: {
				page: 1,
				limit: 3,
                name: '%swiper%',
			}
		}).then(res => {
			rotationList.value = res.data.data.list
		})
	}

    // 轮播图跳转
    const carouselClick = (url)=>{
        if (url) {
            if (url.startsWith('http')) {
                window.open(url)
            } else {
                context.$router.push(url)
            }
        }
    }
	const menuList = ref([])
	const role = ref('')
	const getMenu = () => {
		let params = {
			page: 1,
			limit: 1,
			sort: 'id',
		}
		context?.$http({
			url: "menu/list",
			method: "get",
			params: params
		}).then(res => {
			context?.$toolUtil.storageSet("menus", res.data.data.list[0].menujson);
		})
		menuList.value = context?.$config.menuList
	}
	const loginClick = () => {
		context?.$toolUtil.storageSet('toPath',window.history.state.current)
		router.push('/login')
	}
	const loginOut = () => {
        store.dispatch('user/loginOut')
		context?.$toolUtil.message('退出成功', 'success')
		context?.$toolUtil.storageClear()
		router.replace('/login')
		Token.value = ''
        clearInterval(chatTimer.value)
	}
	//客服聊天
    import emojiData from 'emoji-mart-vue-fast/data/all.json'
	import 'emoji-mart-vue-fast/css/emoji-mart.css'
	import { Picker, EmojiIndex } from 'emoji-mart-vue-fast/src'
	const emojiIndex = new EmojiIndex(emojiData)
	const emojiI18n = {
		categories: {
			search: '搜索结果',
			recent: '经常使用',
			smileys: '表情与情感',
			people: '人物与身体',
			nature: '动物与自然',
			foods: '食物与饮料',
			activity: '活动',
			places: '旅行与地理',
			objects: '物品',
			symbols: '符号标志',
			flags: '旗帜',
			custom: 'Custom',
			joy: '哭笑'
		}
	}
	const showEmoji = ref(false)
	// 选中emoji
	const handleEmoji = (e) => {
        chatForm.value.ask += e.native;
		showEmoji.value = false
	}
	const chatVisible = ref(false)
	const chatForm = ref({
        ask:'',
    })
	const chatList = ref([])
    const scrollFlag = ref(true)
    const chatTimer = ref(null)
	//客服聊天弹窗
	const chatClick = () => {
		getChatList()
		chatVisible.value = true
        scrollFlag.value = true
	}
	//客服聊天聊天列表
	const getChatList = () => {
		context?.$http({
			url: 'chat/list',
			method: 'get',
			params: {
				limit: 1000,
				sort: 'addtime',
				order: 'asc',
				userid: context?.$toolUtil.storageGet('userid')
			}
		}).then(res => {
			for (let x in res.data.data.list) {
				if(x==0){
					res.data.data.list[x].showTime = 1
				}else{
					let jian = new Date(res.data.data.list[x].addtime).getTime() - new Date(res.data.data.list[x-1].addtime).getTime()
					if(jian>18000){
						res.data.data.list[x].showTime = 1
					}else{
						res.data.data.list[x].showTime = 0
					}
				}
			}
			chatList.value = res.data.data.list
			nextTick(() => {
				let div = document.getElementsByClassName('chat-content')[0]
				setTimeout(() => {
                    if (div){
                        if(div.scrollTop+div.clientHeight==div.scrollHeight || scrollFlag.value){
                            div.scrollTop = div.scrollHeight
                            scrollFlag.value = false
                        }
                    }
				}, 100)
			})
		})
	}
    const unread = ref([])
    const getUnread = ()=>{
        context.$http.get('chat/list',{
            params:{
                limit: 100,
                sort: 'addtime',
                order: 'asc',
                userid: context?.$toolUtil.storageGet('userid'),
                isRead:0,
            }
        }).then(res=>{
            if(res.data.code==0){
                unread.value = res.data.data.list.filter(item=>{
                    return item.reply
                })
            }
        }).catch(e=>{})
    }
    if(Token.value){
        chatTimer.value = setInterval(() => {
            if(chatVisible.value){
                getChatList()
                unread.value = []
            }else{
                getUnread()
            }
        }, 3000)
    }
	const chatClose = ()=>{
		setMenuIndex()
	}
	//图片上传
	const action = ref(`${context?.$config.name}/file/upload`)
	const uploadSuccess = (e) => {
        let type;
        if(/(\.png|\.jpg|\.webp)$/i.test(e.file)){    //图片
            type = 2
        }else if(/(\.mp4)$/i.test(e.file)){   //mp4视频
            type = 3
        }else if(/(\.mp3)$/i.test(e.file)){   //mp3音频
            type = 5
        }else{  //文件
            type = 4
        }
		let params = {
			ask: 'file/' + e.file,
            type:type,
			userid: context.$toolUtil.storageGet('userid'),
            userImage:context.$toolUtil.storageGet('headportrait'),
            userName:context.$toolUtil.storageGet('frontName')
		}
		context?.$http({
			url: 'chat/add',
			method: 'post',
			data: params
		}).then(res => {
			context?.$toolUtil.message('发送成功', 'success', () => {
				getChatList()
				chatForm.value.ask = ''
			})
		})
	}
    const downloadFile = (url)=>{
        if(!url){
            return false
        }
        window.open(baseUrl.value + 'file/download?fileName=' + url.replace("file/",''))
    }
	//发送信息
	const addChat = () => {
        if(!chatForm.value.ask)return
		let params = JSON.parse(JSON.stringify(chatForm.value))
        params.type = 1
		params.userid = context.$toolUtil.storageGet('userid')
        params.userTableName = context.$toolUtil.storageGet('frontSessionTable')
        params.userImage = context.$toolUtil.storageGet('headportrait')
        params.userName = context.$toolUtil.storageGet('frontName')
		context.$http({
			url: 'chat/add',
			method: 'post',
			data: params
		}).then(res => {
			context?.$toolUtil.message('发送成功', 'success')
			if (askType.value == 1) {
				setTimeout(()=>{
					getChathelper(params.ask)
				},1000)
			}
			chatForm.value.ask = ''
            scrollFlag.value = true
			getChatList()
		})
	}
	//智能回复
	const askType = ref(1)
    const aiLoading = ref(false)
	//获取自动回复
	const getChathelper = (ask) => {
        context.$http({
            url: 'chathelper/page',
            method: 'get',
            params: {
                ask: "%"+ask.trim()+"%",
                limit: 1
            }
        }).then(res => {
            if (res.data.data.list.length) {
                saveChathelper(res.data.data.list[0].reply)
                scrollFlag.value = true
                aiLoading.value = false
            } else {
                aiLoading.value = true
                let url = `baidu/askai?ask=${ask}`
                context.$http.get(url).then(res => {
                    if (res.data.code == 0) {
                        saveChathelper(res.data.data)
                    } else {
                        saveChathelper('主人，我还不够聪明，无法理解您的意思！')
                    }
                    scrollFlag.value = true
                    aiLoading.value = false
                })
            }
        })
	}
	//保存自动回复
	const saveChathelper = (reply) => {
		context?.$http({
			url: 'chat/save',
			method: 'post',
			data: {
				reply: reply,
				userid: context?.$toolUtil.storageGet('userid'),
                type:1,
                userName:"智能助手"
			}
		}).then(res => {
			chatForm.value.ask = ''
			getChatList()
		})
	}
    const remindVisibie = ref(false)
    const remindForm = ref({})
    const timesAll = ref(null)
    const timesOnce = ref(null)

    const getRecommendAll = async ()=>{
        let res = await context.$http.get('popupremind/list',{params: {type:'全局'}})
        let list = res.data.data.list
        for (let x in list) {
            if (new Date()>new Date(list[x].remindTime)) {
                let obj = await context.$http.get('storeup/page',{params:{refid: list[x].id,tablename: 'popupremind',type: '61'}})
                if (!obj.data.data.list.length) {
                    context.$notify({
                        title: list[x].title,
                        dangerouslyUseHTMLString: true,
                        message: list[x].brief,
                        duration: 0,
                        position: 'bottom-right',
                        onClick() {
                            remindForm.value = list[x]
                            remindVisibie.value = true
                        }
                    })
                    context.$http.post('storeup/add',{
                        userid: store.getters['user/session'].id,
                        refid: list[x].id,
                        tablename: 'popupremind',
                        name: list[x].title,
                        type: '61',
                        picture:''
                    })
                }
            }
        }
        timesAll.value = setTimeout(() => {
            getRecommendAll()
        }, 10000)
    }
    const getRecommendOnce = async ()=>{
        if(!localStorage.getItem('frontToken'))return
        let res = await context.$http.get('popupremind/page',{params: {type:'私人'}})
        let list = res.data.data.list
        for (let x in list) {
            if (new Date()>new Date(list[x].remindTime)) {
                let obj = await context.$http.get('storeup/page',{params:{refid: list[x].id,tablename: 'popupremind',type: '61'}})
                if (!obj.data.data.list.length) {
                    context.$notify({
                        title: list[x].title,
                        dangerouslyUseHTMLString: true,
                        message: list[x].brief,
                        duration: 0,
                        position: 'top-right',
                        onClick() {
                            remindForm.value = list[x]
                            remindVisibie.value = true
                        }
                    })
                    context.$http.post('storeup/add',{
                        userid: store.getters['user/session'].id,
                        refid: list[x].id,
                        tablename: 'popupremind',
                        name: list[x].title,
                        type: '61',
                        picture:''
                    })
                }
            }
        }
        timesOnce.value = setTimeout(() => {
            getRecommendOnce()
        }, 10000)
    }
	//菜单跳转
	const menuHandler = (name) => {
		if(name=='chat')return chatClick()
		if (name == 'center') {
			name = `${context?.$toolUtil.storageGet('frontSessionTable')}Center`
			menuChange('center')
		}
		router.push(name)
	}
	// 获取用户信息
	const getSession = () =>{
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method:'get'
		}).then(res=>{
			context?.$toolUtil.storageSet('userid',res.data.data.id)
			if(context?.$toolUtil.storageGet('frontSessionTable') == 'yonghu'){
				context?.$toolUtil.storageSet("frontName", res.data.data.yonghuzhanghao)
			}
			if(context?.$toolUtil.storageGet('frontSessionTable') == 'yonghu'){
				context?.$toolUtil.storageSet('headportrait',res.data.data.touxiang||'')
			}
		})
	}
	init()
</script>
<style lang="scss">
    .el-aside {
        transition: width 0.15s;
        -webkit-transition: width 0.15s;
        -moz-transition: width 0.15s;
        -webkit-transition: width 0.15s;
        -o-transition: width 0.15s;
    }
    .chat-badge{
        position: absolute;
        background: red;
        color: rgb(255, 255, 255);
        font-size: 12px;
        border-radius: 14px;
        padding:0 4px;
        height: 14px;
        display: flex;
        justify-content: center;
        align-items: center;
        top: -4px;
        right: -10px;
    }
.index_top .top-header {
    display: flex;
    align-items: center;
    padding: 10px 30px;
    gap: 16px;
}

.index_top .projectName {
    margin-right: auto;
    font-size: 24px;
    font-weight: 700;
}

.index_top .weather {
    display: flex;
}

.index_top .avatar-wrapper {
    display: flex;
    align-items: center;
    gap: 6px;
}

.index_top img.user-avatar {
    width: 40px!important;
    height: 40px;
}
.bottom_view {
    min-height: 100px;
    background: #333;
    color: #fff;
    display: flex;
    justify-content: center;
    align-items: center;
}

.rotation_view .swiper-slide img {width: 100%;height: 100%;object-fit: cover;}

.rotation_view .swiper {
    height: 25vw;
}
.breadcrumb-wrapper {
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
    padding: 10px;
}

.chat_view {
    display: flex;
    flex-direction: column;
    margin: 30px 0px;
    padding: 30px;
    background: #93d1bc87;
    border: 0px solid rgb(221, 221, 221);
    border-radius: 4px;
    font-size: 16px;
}

.chat_view .chat-content{
    margin: 0px 0px 30px;
    padding: 0px 0px 30px;
    max-height: 300px;
    height: 300px;
    overflow-y: scroll;
    border: 1px solid rgb(221, 221, 221) !important;
    background: rgb(255, 255, 255) !important;
    border-radius: 0px;
}

.chat_view .chat-content .chat-item .chat_time{
    width: 100%;
    text-align: center;
    font-size: 16px;
    color: rgb(153, 153, 153);
    padding: 4px 0px;
    position: absolute;
    top: 0;
}

.chat_view .chat-content .chat-item .left-content{
    margin: 0px 0px 10px;
    padding: 10px;
    display: inline-flex;
    max-width: 80%;
}

.chat_view .chat-content .chat-item .left-content .text-content{
    background-color: rgb(240, 249, 235);
    color: rgb(103, 194, 58);
}

.chat_view .chat-content .chat-item .chat_img{
    width: 120px;
    margin: 0 10px;
}

.chat_view .chat-content .chat-item .right-content{
    margin: 0px 0px 10px;
    padding: 10px;
    display: inline-flex;
    margin-left: auto;
    max-width: 80%;
}

.chat_view .chat-content .chat-item .right-content .text-content{
    background-color: rgb(253, 246, 236);
    color: rgb(230, 162, 60);
}


.chat_view .input_box{
    display: flex;
    align-items: center;
}

.chat_view .input_box .el-textarea{
    position: relative;
    display: inline-block;
    width: 100%;
    vertical-align: bottom;
    font-size: 14px;
}



.chat_view .save_box{
width: 100%;
    display: flex;
    margin: 10px 0px 0px;
}

.chat_view .save_box .el-button--primary{
    margin: 0px 10px 0px 0px;
    padding: 0px 24px;
    width: auto;
    height: 36px;
    font-size: 14px;
    color: rgb(255, 255, 255);
    border-radius: 4px;
    border: 0px solid rgb(252, 203, 130);
    background: var(--theme);
    cursor: pointer;
    min-width: 110px;
}

.chat_view .input_box {
    display: flex;
    flex-wrap: wrap;
}

.chat_view .actionBar {
    width: 100%;
    display: flex;
    align-items: center;
    gap: 10px;
}
.chat_view .upload {
    display: flex;
}

.chat_view .input-row {
    width: 100%;
}

.chat_view .send-box {
    margin-left: auto;
}

.chat_view .input_box {
    background: #fff;
    padding: 14px 20px;
    border: 1px solid #ddd;
}
.chat_view .el-textarea__inner {
    border: none!important;
    box-shadow: none!important;
    resize: none!important;
}
.chat_view .el-textarea__inner:focus {
    outline: none!important;
    box-shadow: none!important;
}

.chat-item {
    display: flex;
    padding-top: 24px;
    position: relative;
}

.right-content .user {
    order: 2;
    margin-left: 10px;
}
.left-content .user {
    order: 0;
    margin-right: 10px;
}
.user span {
    display: none;
}

.user img {
    width: 40px!important;
    height: 40px!important;
}
</style>