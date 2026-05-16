const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '家庭调料管理',
					icon: '',
					child:[
						{
							name:'家庭调料',
                            url:'/index/jiatingdiaoliaoList'

						},
					]
				},

				{
					name: '食材信息管理',
					icon: '',
					child:[
						{
							name:'食材信息',
                            url:'/index/shicaixinxiList'

						},
					]
				},

			]
        }
    },
    getProjectName(){
        return {
            projectName: `基于Python的家庭调料品与食材时效提醒的设计与实现`
        } 
    }
}
export default config
