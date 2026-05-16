<template>
	<div class="home_view">

		<div class="countList">
			<el-collapse-transition v-if="btnAuth('shicaixinxi','首页总数')">
				<el-card v-show="countTypeList.closeshicaixinxiCountType" class="count-item">
					<template #header>
						<div class="card_head_title">
							食材信息
						</div>
						<div class="card_head_right">
							<el-icon @click="countTypeClick('hiddenshicaixinxiCountType')" class="showIcons"
								:class="countTypeList.hiddenshicaixinxiCountType?'showIcons1':''">
								<ArrowUpBold />
							</el-icon>
							<el-icon @click="countTypeClick('closeshicaixinxiCountType')" class="closeIcons">
								<CloseBold />
							</el-icon>
						</div>
					</template>
					<el-collapse-transition>
						<div class="count_item" v-show="countTypeList.hiddenshicaixinxiCountType">
							<div class="count_title"><span>食材信息总数</span></div>
							<div class="count_num"><countTo :startVal="0" :endVal="shicaixinxiCount" :duration="1000"></countTo></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>

		<div class="chartList">
			<el-collapse-transition v-if="btnAuth('shicaixinxi','首页统计')">
				<el-card v-show="cardTypeList.closeshicaixinxiChartType1" class="chart-item">
					<template #header>
						<div class="card_head_title">
							食材信息
						</div>
						<div class="card_head_right">
							<el-icon @click="cardTypeClick('hiddenshicaixinxiChartType1')" class="showIcons"
									 :class="cardTypeList.hiddenshicaixinxiChartType1?'showIcons1':''">
								<ArrowUpBold />
							</el-icon>
							<el-icon @click="cardTypeClick('closeshicaixinxiChartType1')" class="closeIcons">
								<CloseBold />
							</el-icon>
						</div>
					</template>
					<el-collapse-transition>
						<div class="card_item" v-show="cardTypeList.hiddenshicaixinxiChartType1">
							<div class="chart-title"><span>美食统计</span></div>
							<div id="shicaixinxishicaimingchengEchart1" class="Echart" style="width: 100%;height: 400px;"></div>
						</div>
					</el-collapse-transition>
				</el-card>
			</el-collapse-transition>
		</div>

<div class="row3">


</div>

	</div>
</template>

<script setup>
	import {
		inject,
		nextTick,
		ref,
		getCurrentInstance,
		computed,
		onMounted,
	} from 'vue';
	import {
		useStore
	} from 'vuex';
	const moment = window.moment
	const store = useStore()
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const projectName = context.$project.projectName
	const user = computed(()=>store.getters['user/session'])
	//权限验证
	const btnAuth = (e,a)=>{
		return context?.$toolUtil.isAuth(e,a)
	}
	import countTo from '@/components/count-to/vue-countTo.vue';
	const countTypeList = ref({
	})
	const getCountList=()=>{
		countTypeList.value.closeshicaixinxiCountType = true
		countTypeList.value.hiddenshicaixinxiCountType = true
		if(btnAuth('shicaixinxi','首页总数')){
			getshicaixinxiCount()
		}
	}
	const shicaixinxiCount = ref(0)
	const getshicaixinxiCount = () => {
		context?.$http({
			url:'shicaixinxi/count',
			method: 'get'
		}).then(res=>{
			shicaixinxiCount.value = res.data.data
		})
	}
	const countTypeClick = (e) => {
		countTypeList.value[e] = !countTypeList.value[e]
	}
	//获取总数
	getCountList()
	const cardTypeClick = (e) =>{
		cardTypeList.value[e] = !cardTypeList.value[e]
		setTimeout(()=>{
			getChartList()
		},1000)
	}
	const cardTypeList = ref({
		closeshicaixinxiChartType1: true,
		hiddenshicaixinxiChartType1: true,
	})
	//判断是否有统计图筛选权限
	const changeStatQuery = (arr)=>{
		if(!arr){	//不传限制条件，默认都可见
			return true
		}
		let role = localStorage.getItem('role')
		for(let x in arr){
			if(arr[x] == role) {
				return true
			}
		}
		return false
	}
	const getshicaixinxiChart1 = () => {
		nextTick(async ()=>{
			var shicaimingchengEchart1 = echarts.init(document.getElementById("shicaixinxishicaimingchengEchart1"), null);
			let params = {}
			context?.$http({
				url: "shicaixinxi/group/shicaimingcheng?order=desc",
				method: "get",
				params
			}).then(obj=>{
				let res = obj.data.data
				let xAxis = [];
				let yAxis = [];
				let dataList = []
				for(let i=0;i<res.length;i++){
				    xAxis.push(res[i].shicaimingcheng);
				    yAxis.push(parseFloat((res[i].total)));
					dataList.push({
				        value: parseFloat((res[i].total)),
				        name: res[i].shicaimingcheng				    })
				}

				var option = {};
				option = {
    title: {
        show:true,
        text: '美食统计',
        left: 'center'
    },
    grid:{
        containLabel:true
    },
    tooltip: {
        trigger: 'item',
        formatter: '{b} : {c}'
    },
    xAxis: {
        data: xAxis.slice(0,12), 
        type: 'category',
        axisLabel: {
        "interval": 0,
        "rotate": 30,
        "width": 120,
        "overflow": "truncate",
        "ellipsis": "..."
        }
    },
    yAxis: {
        type: 'value',
        "minInterval": 1
    },
    series:{
        data: yAxis.slice(0,12), 
        type: 'bar',
        colorBy:'data',
        barWidth: 40
    }
}
				shicaimingchengEchart1.clear()
				// 使用刚指定的配置项和数据显示图表。
				shicaimingchengEchart1.setOption(option);
				//根据窗口的大小变动图表
				shicaimingchengEchart1.resize();
			})
		})
	}
	const getChartList = () => {
		if(btnAuth('shicaixinxi','首页统计')){
			getshicaixinxiChart1()
		}
	}
	//获取统计图数据
	getChartList()
</script>
<style lang="scss" scoped>
	// 首页盒子
	.home_view {
        background-image: url("http://clfile.zggen.cn/20250728/efa8c4527e0d4b5fa31b9fa123463b16.webp")!important;
	}

	.showIcons {
		transition: transform 0.3s;
		margin-right: 10px;
	}

	.showIcons1 {
		transform: rotate(-180deg);
	}
</style>
<style>
.condition-box {
	display: flex;
	gap: 10px;
	justify-content: center;
}

.condition-box>* {
	max-width: 300px;
}
.home_view .countList {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
}

.home_view .count-item {
    flex: 1;
    min-width: 20%;
    position: relative;
    border-radius: 14px;
}

.home_view .el-card__header {
    display: none;
}

.home_view .count_title {
    color: #999;
}

.home_view .count_num {
    font-size: 26px;
    font-weight: 700;
    line-height: 60px;
}

.home_view .count-item:before {
    content:'';
    width: 70px;
    height: 70px;
    background-size:100% 100%;
    position: absolute;
    top: 20px;
    right: 20px;
    background-image: url(http://clfile.zggen.cn/20250728/1c5c95ac0e45404ab7f32efd9f0efe8b.webp);
}
.home_view .count-item:nth-child(4n+2):before{
    background-image: url(http://clfile.zggen.cn/20250728/9fb3c22f32b141a8a7b6df52d73a5b60.webp);
}
.home_view .count-item:nth-child(4n+3):before{
    background-image: url(http://clfile.zggen.cn/20250728/afe3f5ea390b48fe960d49997da854d1.webp);
}
.home_view .count-item:nth-child(4n+4):before{
    background-image: url(http://clfile.zggen.cn/20250728/31fbbfc7d08041eeabb48fd4c75f4d5f.webp);
}

.home_view {
    padding: 30px;
    background: #fef7db;
}

.home_view .chartList {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    margin-top: 30px;
}

.home_view .chart-item {
    flex: 1;
    min-width: 40%;
    border-radius: 16px;
}

.home_view .row3 {
    width: 100%;
    display: flex;
    margin-top: 30px;
    gap: 30px;
}
.home_view .el-carousel img {
    object-fit: cover;
}

.home_view .el-carousel {
    margin-bottom: 20px;
}
.home_view .chart-title {
    display: none;
}

/* 后台首页新闻详情图片*/
.newImg{
    width: 100%;
    text-align: center;
    margin: 0 0 5px;
}
.newImg img{
    width: auto !important;
    height: auto !important;
    object-fit: contain !important;
    max-height: auto !important;
    max-width: 100%;
}
.home-calendar{
  border: 0px solid rgb(238, 238, 238);
  box-shadow: rgba(0, 0, 0, 0.1) 0px 0px 0px;
  margin: 0px auto 30px;
  color: rgb(102, 102, 102);
  width: 30%;
  min-width: 480px;
  font-size: inherit;
  height: auto;
  background: #fff;
  border-radius: 16px;
  overflow: hidden;
  padding: 0 30px 30px;
}
.home-calendar .header{
  padding: 20px 40px;
  border-color: rgba(126, 96, 16, 0.1);
  flex-wrap: wrap;
  background: #fef7db;
  border-width: 0px 0px 1px;
  display: flex;
  width: 100%;
  border-style: solid;
  justify-content: space-between;
  height: auto;
}
.home-calendar .header .btn{
  cursor: pointer;
  border: 0px solid rgb(153, 153, 153);
  padding: 0px 0px 0px 12px;
  align-items: center;
  color: rgb(102, 102, 102);
  border-radius: 4px;
  display: flex;
  width: auto;
  font-size: inherit;
  justify-content: center;
  order: 2;
}
.home-calendar .header .title{
  padding: 0px 10px;
  font-size: 24px;
  align-items: center;
  justify-content: center;
  display: flex;
  color: rgb(51, 51, 51);
}
.home-calendar table{
  width: 100%;
  padding: 0px 0px 20px;
  height: auto;
}
.home-calendar tbody,.home-calendar thead{
  width: 100%;
}
.home-calendar tr{
  width: 100%;
  align-items: center;
  justify-content: center;
  display: flex;
}
.home-calendar th{
  align-items: center;
  flex: 1;
  display: flex;
  line-height: 50px;
  justify-content: center;
}
.home-calendar td{
  cursor: pointer;
  padding: 12px 12px 12px;
  flex: 1;
  display: flex;
  justify-content: center;
  text-align: center;
}

.home-calendar .header .btn.lastYear,.home-calendar .header .btn.nextYear {
    display: none;
}

.home-calendar .btn.lastMonth {
    margin-left: auto;
}

.home-calendar:before {
    content: '日历';
    font-size: 22px;
    color: #555;
    line-height: 60px;
}

.home-calendar table {
    background: #fef7db;
}

.home-calendar .header .btn .text {
    display: none;
}

.home-calendar .lastMonth .iconfont {
    transform: rotate(180deg);
}

.home-calendar .iconfont {
    font-size: 28px;
    background: #fff;
    border-radius: 50%;
}
</style>