<template>
	<div>
		<el-dialog modal-class="edit_form_modal" class="edit_form" v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" :rules="rules">
				<el-row >
					<el-col :span="12">
						<el-form-item label="食材名称" prop="shicaimingcheng">
							<el-input class="list_inp" v-model="form.shicaimingcheng" placeholder="食材名称"
                                type="text"
								:readonly="!isAdd||disabledForm.shicaimingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12" >
						<el-form-item label="食材类别" prop="shicaileibie">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.shicaileibie?true:false"
								v-model="form.shicaileibie" 
								placeholder="请选择食材类别"
								>
								<el-option v-for="(item,index) in shicaileibieLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="产地" prop="chandi">
							<el-input class="list_inp" v-model="form.chandi" placeholder="产地"
                                type="text"
								:readonly="!isAdd||disabledForm.chandi?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="规格" prop="guige">
							<el-input class="list_inp" v-model="form.guige" placeholder="规格"
                                type="text"
								:readonly="!isAdd||disabledForm.guige?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="单价" prop="danjia">
							<el-input class="list_inp" v-model.number="form.danjia" placeholder="单价"
                                type="number"
                                @mousewheel.native.prevent
								:readonly="!isAdd||disabledForm.danjia?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="保质期" prop="baozhiqi">
							<el-input class="list_inp" v-model="form.baozhiqi" placeholder="保质期"
                                type="text"
								:readonly="!isAdd||disabledForm.baozhiqi?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="过期日期" prop="guoqiriqi">
							<el-date-picker
								class="list_date"
								v-model="form.guoqiriqi"
								format="YYYY 年 MM 月 DD 日"
								value-format="YYYY-MM-DD"
								type="date"
								:readonly="!isAdd||disabledForm.guoqiriqi?true:false"
								placeholder="请选择过期日期" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="储存方式" prop="chucunfangshi">
							<el-input class="list_inp" v-model="form.chucunfangshi" placeholder="储存方式"
                                type="text"
								:readonly="!isAdd||disabledForm.chucunfangshi?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item prop="fengmian"
									  label="封面"
						>
							<uploads
								:disabled="!isAdd||disabledForm.fengmian?true:false"
								action="file/upload"
								tip="请上传封面"
								style="width: 100%;text-align: left;"
								:fileUrls="form.fengmian?form.fengmian:''" 
								@change="fengmianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="食材简绍" prop="shicaijianshao">
							<el-input v-model="form.shicaijianshao" placeholder="食材简绍" type="textarea"
							:readonly="!isAdd||disabledForm.shicaijianshao?true:false"
							/>
						</el-form-item>
					</el-col>

				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="cancel_btn" @click="closeClick">取消</el-button>
					<el-button class="confirm_btn" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
    import {
        useStore
    } from 'vuex';
	const moment = window.moment
    const store = useStore()
    const user = computed(()=>store.getters['user/session'])
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
    const isAdmin = localStorage.getItem('isAdmin')||context.$toolUtil.storageGet("sessionTable")=='users'
	//基础信息
	const tableName = 'shicaixinxi'
	const formName = '食材信息'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
        shicaimingcheng : false,
        shicaileibie : false,
        chandi : false,
        guige : false,
        danjia : false,
        baozhiqi : false,
        guoqiriqi : false,
        chucunfangshi : false,
        shicaijianshao : false,
        fengmian : false,
        storeupNumber : false,
        clicktime : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	const rules = ref({
		shicaimingcheng: [
		],
		shicaileibie: [
		],
		chandi: [
		],
		guige: [
		],
		danjia: [
			{ validator: context.$toolUtil.validator.number, trigger: 'blur' },
		],
		baozhiqi: [
		],
		guoqiriqi: [
		],
		chucunfangshi: [
		],
		shicaijianshao: [
		],
		fengmian: [
		],
		storeupNumber: [
			{ validator: context.$toolUtil.validator.intNumber, trigger: 'blur' },
		],
		clicktime: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//食材类别列表
	const shicaileibieLists = ref([])
	//封面上传回调
	const fengmianUploadSuccess=(e)=>{
		form.value.fengmian = e
	}
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			shicaimingcheng: '',
			shicaileibie: '',
			chandi: '',
			guige: '',
			danjia: '',
			baozhiqi: '',
			guoqiriqi: '',
			chucunfangshi: '',
			shicaijianshao: '',
			fengmian: '',
			clicktime: '',

		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='shicaimingcheng'){
					form.value.shicaimingcheng = row[x];
					disabledForm.value.shicaimingcheng = true;
					continue;
				}
				if(x=='shicaileibie'){
					form.value.shicaileibie = row[x];
					disabledForm.value.shicaileibie = true;
					continue;
				}
				if(x=='chandi'){
					form.value.chandi = row[x];
					disabledForm.value.chandi = true;
					continue;
				}
				if(x=='guige'){
					form.value.guige = row[x];
					disabledForm.value.guige = true;
					continue;
				}
				if(x=='danjia'){
					form.value.danjia = row[x];
					disabledForm.value.danjia = true;
					continue;
				}
				if(x=='baozhiqi'){
					form.value.baozhiqi = row[x];
					disabledForm.value.baozhiqi = true;
					continue;
				}
				if(x=='guoqiriqi'){
					form.value.guoqiriqi = row[x];
					disabledForm.value.guoqiriqi = true;
					continue;
				}
				if(x=='chucunfangshi'){
					form.value.chucunfangshi = row[x];
					disabledForm.value.chucunfangshi = true;
					continue;
				}
				if(x=='shicaijianshao'){
					form.value.shicaijianshao = row[x];
					disabledForm.value.shicaijianshao = true;
					continue;
				}
				if(x=='fengmian'){
					form.value.fengmian = row[x];
					disabledForm.value.fengmian = true;
					continue;
				}
				if(x=='storeupNumber'){
					form.value.storeupNumber = row[x];
					disabledForm.value.storeupNumber = true;
					continue;
				}
				if(x=='clicktime'){
					form.value.clicktime = row[x];
					disabledForm.value.clicktime = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			formVisible.value = true
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
		})
		context?.$http({
			url: `option/shicaileibie/shicaileibie`,
			method: 'get',
		}).then(res=>{
			shicaileibieLists.value = res.data.data
		})
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save= async ()=>{
		if(form.value.fengmian!=null) {
			form.value.fengmian = form.value.fengmian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		formRef.value.validate(async (valid)=>{
			if(valid){
				if(type.value == 'cross'){
					if(crossColumnName.value!=''){
						if(!crossColumnName.value.startsWith('[')){
							for(let o in objcross){
								if(o == crossColumnName.value){
									objcross[o] = crossColumnValue.value
								}
							}
							//修改跨表数据
							await changeCrossData(objcross)
						}else{
							crossUserId = user.value.id
							crossRefId = objcross['id']
							crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
						}
					}
				}
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(async (res)=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(async res=>{
								emit('formModelChange')
								context?.$toolUtil.message(`操作成功`,'success')
                                formVisible.value = false
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(async (res)=>{
						emit('formModelChange')
						context?.$toolUtil.message(`操作成功`,'success')
                        formVisible.value = false
					})
				}
			}else{
                context.$message.error('请完善信息')
            }
		})
	}
	//修改跨表数据
	const changeCrossData = async (row,key)=>{
        if(type.value == 'cross'){
			let data = row
			if(key){	//如果有指定key，则只更新key属性
				data = {
					id:row.id,
				}
				data[key] = row[key]
			}
            await context?.$http({
                url: `${crossTable.value}/update`,
                method: 'post',
                data: data
            }).then(res=>{})
        }
	}
</script>
<style lang="scss" scoped>
</style>
