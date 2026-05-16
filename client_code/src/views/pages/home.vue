<template>
    <div class="home_box">



			<!-- 食材信息推荐 -->
            <div class="recomList_view">
<div class="tableName">食材信息推荐</div>
<div class="list">
    <div v-for="(item,index) in shicaixinxiRecomList" @click="detailClick('shicaixinxi',item.id)" class="item" style="cursor: pointer;">
        <template v-if="index==0">
            <el-carousel v-if="item.imgUrls">
              <el-carousel-item v-for="url in item.imgUrls">
                <img :src="url" alt="">
              </el-carousel-item>
            </el-carousel>
        </template>
        <template v-else>
            <img v-if="item.imgUrls" :src="item.imgUrls[0]" alt="">
            <div class="content">

<div class="title">食材名称：{{item.shicaimingcheng}}</div>
<div class="title">食材类别：{{item.shicaileibie}}</div>
<div class="title">产地：{{item.chandi}}</div>

                <div class="num-row">

<div class="storeupnum">
	<span class="iconfont icon-likeline4"></span>
	<div class="num">{{item.storeupNumber}}</div>
</div>


                </div>
            </div>
        </template>
    </div>
</div>
<div class="more-row">
    <div class="more" @click="moreClick('shicaixinxi')" style="cursor: pointer;">更多</div>
</div>
            </div>





    </div>
</template>

<script setup>
	import {
		ref,
        computed,
		getCurrentInstance
	} from 'vue';
    const moment = window.moment
	import {
		useRouter
	} from 'vue-router';
    import {
        useStore
    } from 'vuex';
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const router = useRouter()
    const baseUrl = ref(context.$config.url)
	//食材信息推荐
	const shicaixinxiRecomCategorys = ref([])
	const shicaixinxiRecom_index = ref(-1)
	const getshicaixinxiRecomCategorys = () => {
		context?.$http({
			url: 'option/shicaileibie/shicaileibie',
			method: 'get',
		}).then(res => {
			shicaixinxiRecomCategorys.value = res.data.data
            shicaixinxiRecomCategorys.value = shicaixinxiRecomCategorys.value.splice(0,10)
		})
	}
	getshicaixinxiRecomCategorys()
	const shicaixinxiRecomCategoryChange = (index)=>{
		shicaixinxiRecom_index.value = index
		getshicaixinxiRecomList()
	}
	const shicaixinxiRecomList = ref([])
	const getshicaixinxiRecomList = () => {
		let autoSortUrl = 'shicaixinxi/autoSort'
		if(context?.$toolUtil.storageGet('frontToken')){
			autoSortUrl = "shicaixinxi/autoSort2"
		}
		let params = {
			page: 1,
			limit: 8,
		}
		if(shicaixinxiRecom_index.value>=0){
            params.shicaileibie = shicaixinxiRecomCategorys.value[shicaixinxiRecom_index.value]
		}
		context?.$http({
			url: autoSortUrl,
			method: 'get',
			params: params
		}).then(res => {
			shicaixinxiRecomList.value = res.data.data.list
			shicaixinxiRecomList.value.forEach(item=>{
				if(item.fengmian!=null){
					item.imgUrls = item.fengmian.split(',').map(item=>(isHttp(item)?'':context.$config.url)+item)
				}else{
                    item.imgUrls = []
                }
			})
		})
	}
	//判断图片链接是否带http
	const isHttp = (str) => {
        return str && str.substr(0,4)=='http';
    }
	//跳转详情
	const detailClick = (table,id) => {
		router.push(`/index/${table}Detail?id=${id}`)
	}
	const moreClick = (table) => {
		router.push(`/index/${table}List`)
	}
	const init = () => {
		//食材信息推荐
		getshicaixinxiRecomList()
	}
	init()
</script>

<style lang="scss">
.home_box {
    width: 80%;
    margin: 0 auto;
    padding: 30px 0;
}
.recomList_view {
    margin-top: 30px;
}

.recomList_view .categoryList {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
    padding: 20px;
}

.recomList_view .list {
    width: calc(100% + 20px);
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    margin-top: 30px;
}

.recomList_view .list .item {
    width: calc(25% - 20px);
    border-radius: 10px;
    overflow: hidden;
    background: #f0f0f0;
}

.recomList_view .item img {
    width: 100%;
    height: 242px;
    object-fit: cover;
}

.recomList_view .thumbsupnum,.recomList_view  .storeupnum,.recomList_view .clicknum {
    display: flex;
    align-items: center;
    gap: 6px;
}

.recomList_view .num-row {
    display: flex;
    justify-content: space-between;
    margin-top: 10px;
}

.recomList_view .tableName {
    text-align: center;
    font-size: 26px;
}

.recomList_view .categoryList .item {
    background: #f0f0f0;
    padding: 10px 20px;
    text-align: center;
    min-width: 100px;
}

.recomList_view .el-carousel {
    height: 100%;
}

.recomList_view .el-carousel img {
    height: 100%;
}

.recomList_view .el-carousel__container {
    height: 100%;
}

.recomList_view .content {
    padding: 14px;
}

.recomList_view .price {
    text-align: right;
    color: #ff1100;
    font-weight: 700;
}

.recomList_view .price .number {
    font-size: 20px;
}

.recomList_view .thumbsupnum {
    color: #ff3d00;
}

.recomList_view .storeupnum {
    color: #ff8400;
}

.recomList_view .clicknum {
    color: #ff0015;
}
.recomList_view .more-row {
    display: flex;
    margin-top: 20px;
    justify-content: center;
}

.recomList_view .more {
    background: #f0f0f0;
    padding: 10px;
    text-align: center;
    width: 200px;
}
</style>