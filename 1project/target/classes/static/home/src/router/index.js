import Vue from 'vue';
import VueRouter from 'vue-router';
import index from '../views/index.vue'
import login from '../views/account/login.vue';
Vue.use(VueRouter)

const routes = [
	// 主页
	{
		path: '/',
		name: 'index',
		component: index
	},
	// 登录
	{
		path: '/account/login',
		name: 'login',
		component: login
	},
	// 忘记密码
	{
		path: '/account/forgot',
		name: 'forgot',
		component: () => import('../views/account/forgot.vue')
	},
	// 注册账号
	{
		path: '/account/register',
		name: 'register',
		component: () => import('../views/account/register.vue')
	},
	{
    path: "/filePreview",
    name: "filePreview",
    component: () => import("../views/filePreview/filePreview.vue"),
    meta: {
			title: "文件预览",
    },
  },
											// 二维码生成结束
		// 媒体图片
	{
		path: '/media/image',
		name: 'media_image',
		component: () => import('../views/media/image.vue')
	},

	// 音乐
	// {
	// 	path: '/media/music',
	// 	name: 'media_music',
	// 	component: () => import('../views/media/music.vue')
	// },
	// 媒体视频
	{
		path: '/media/video',
		name: 'media_video',
		component: () => import('../views/media/video.vue')
	},
	// 媒体视频
	{
		path: '/user_center/index',
		name: 'user_center_index',
		component: () => import('../views/user_center/index.vue')
	},
	// 文章路由
	{
		path: '/article/list',
		name: 'article_list',
		component: () => import('../views/article/list.vue')
	},
	{
		path: '/article/details',
		name: 'article_details',
		component: () => import('../views/article/details.vue')
	},
	// 浏览网站
	// 收藏路由
	{
		path: '/user/collect',
		name: 'collect_list',
		component: () => import('../views/user/collect.vue')
	},
	// 点赞路由
	{
		path: '/user/praise',
		name: 'praise_list',
		component: () => import('../views/user/praise.vue')
	},

	{
		path: '/comment/table',
		name: 'comment_table',
		component: () => import('../views/comment/table.vue')
	},
	{
		path: '/comment/view',
		name: 'comment_view',
		component: () => import('../views/comment/view.vue')
	},

	// 考试路由
	{
		path: '/exam/list',
		name: 'exam_list',
		component: () => import('../views/exam/list.vue')
	},

	{
		path: '/exam/details',
		name: 'exam_details',
		component: () => import('../views/exam/details.vue')
	},
	// 考试路由
	{
		path: '/exam/table',
		name: 'exam_table',
		component: () => import('../views/exam/table.vue')
	},
	{
		path: '/exam/view',
		name: 'exam_view',
		component: () => import('../views/exam/view.vue')
	},
	{
		path: '/question_table/table',
		name: 'question_table_table',
		component: () => import('../views/exam/question_table.vue'),
		meta: {
			index: 0,
			title: '题库列表'
		}
	},
	{
		path: '/question_table/table',
		name: 'question_table_table',
		component: () => import('../views/exam/question_table.vue'),
		meta: {
			index: 0,
			title: '题库列表'
		}
	},
	{
		path: '/question_view/view',
		name: 'question_view_view',
		component: () => import('../views/exam/question_view.vue'),
		meta: {
			index: 0,
			title: '题库详情'
		}
	},
	{
		path: '/score_table/table',
		name: 'score_table_table',
		component: () => import('../views/exam/score_table.vue'),
		meta: {
			index: 0,
			title: '评分列表'
		}
	},
	{
		path: '/score_view/view',
		name: 'score_view_view',
		component: () => import('../views/exam/score_view.vue'),
		meta: {
			index: 0,
			title: '评分详情'
		}
	},
	{
		path: '/answer_view/view',
		name: 'answer_view_view',
		component: () => import('../views/exam/answer_view.vue'),
		meta: {
			index: 0,
			title: '评分详情'
		}
	},
	{
		path: '/log_table/table',
		name: 'exam_log_table',
		component: () => import('../views/exam/log_table.vue')
	},
	{
		path: '/log_view/view',
		name: 'exam_log_view',
		component: () => import('../views/exam/log_view.vue')
	},
	


	// 公告路由
	{
		path: '/notice/list',
		name: 'notice_list',
		component: () => import('../views/notice/list.vue')
	},
	{
		path: '/notice/details',
		name: 'notice_details',
		component: () => import('../views/notice/details.vue')
	},
	// 普通用户表格路由
	{
		path: '/ordinary_user/table',
		name: '/ordinary_user_table',
		component: () => import('../views/ordinary_user/table.vue')
	},
	// 普通用户详情路由
	{
		path: '/ordinary_user/view',
		name: '/ordinary_user_view',
		component: () => import('../views/ordinary_user/view.vue')
	},
	
	
	
	
	
	// 课程类型表格路由
	{
		path: '/course_type/table',
		name: '/course_type_table',
		component: () => import('../views/course_type/table.vue')
	},
	// 课程类型详情路由
	{
		path: '/course_type/view',
		name: '/course_type_view',
		component: () => import('../views/course_type/view.vue')
	},
	
	
	
	
	
	// 在线学习表格路由
	{
		path: '/online_learning/table',
		name: '/online_learning_table',
		component: () => import('../views/online_learning/table.vue')
	},
	// 在线学习详情路由
	{
		path: '/online_learning/view',
		name: '/online_learning_view',
		component: () => import('../views/online_learning/view.vue')
	},
	
		// 在线学习列表路由
	{
		path: '/online_learning/list',
		name: '/online_learning_list',
		component: () => import('../views/online_learning/list.vue')
	},
	
		// 在线学习详情路由
	{
		path: '/online_learning/details',
		name: '/online_learning_details',
		component: () => import('../views/online_learning/details.vue')
	},
	
	
	
	// 中医典籍表格路由
	{
		path: '/class_nameics_of_traditional_chinese_medicine/table',
		name: '/class_nameics_of_traditional_chinese_medicine_table',
		component: () => import('../views/class_nameics_of_traditional_chinese_medicine/table.vue')
	},
	// 中医典籍详情路由
	{
		path: '/class_nameics_of_traditional_chinese_medicine/view',
		name: '/class_nameics_of_traditional_chinese_medicine_view',
		component: () => import('../views/class_nameics_of_traditional_chinese_medicine/view.vue')
	},
	
		// 中医典籍列表路由
	{
		path: '/class_nameics_of_traditional_chinese_medicine/list',
		name: '/class_nameics_of_traditional_chinese_medicine_list',
		component: () => import('../views/class_nameics_of_traditional_chinese_medicine/list.vue')
	},
	
		// 中医典籍详情路由
	{
		path: '/class_nameics_of_traditional_chinese_medicine/details',
		name: '/class_nameics_of_traditional_chinese_medicine_details',
		component: () => import('../views/class_nameics_of_traditional_chinese_medicine/details.vue')
	},
	
	
	
	// 中医类型表格路由
	{
		path: '/type_of_traditional_chinese_medicine/table',
		name: '/type_of_traditional_chinese_medicine_table',
		component: () => import('../views/type_of_traditional_chinese_medicine/table.vue')
	},
	// 中医类型详情路由
	{
		path: '/type_of_traditional_chinese_medicine/view',
		name: '/type_of_traditional_chinese_medicine_view',
		component: () => import('../views/type_of_traditional_chinese_medicine/view.vue')
	},
	
	
	
	
	
	// 中医宣传表格路由
	{
		path: '/propaganda_of_traditional_chinese_medicine/table',
		name: '/propaganda_of_traditional_chinese_medicine_table',
		component: () => import('../views/propaganda_of_traditional_chinese_medicine/table.vue')
	},
	// 中医宣传详情路由
	{
		path: '/propaganda_of_traditional_chinese_medicine/view',
		name: '/propaganda_of_traditional_chinese_medicine_view',
		component: () => import('../views/propaganda_of_traditional_chinese_medicine/view.vue')
	},
	
		// 中医宣传列表路由
	{
		path: '/propaganda_of_traditional_chinese_medicine/list',
		name: '/propaganda_of_traditional_chinese_medicine_list',
		component: () => import('../views/propaganda_of_traditional_chinese_medicine/list.vue')
	},
	
		// 中医宣传详情路由
	{
		path: '/propaganda_of_traditional_chinese_medicine/details',
		name: '/propaganda_of_traditional_chinese_medicine_details',
		component: () => import('../views/propaganda_of_traditional_chinese_medicine/details.vue')
	},
	
	
	
	// 名师讲堂表格路由
	{
		path: '/master_lecture_hall/table',
		name: '/master_lecture_hall_table',
		component: () => import('../views/master_lecture_hall/table.vue')
	},
	// 名师讲堂详情路由
	{
		path: '/master_lecture_hall/view',
		name: '/master_lecture_hall_view',
		component: () => import('../views/master_lecture_hall/view.vue')
	},
	
		// 名师讲堂列表路由
	{
		path: '/master_lecture_hall/list',
		name: '/master_lecture_hall_list',
		component: () => import('../views/master_lecture_hall/list.vue')
	},
	
		// 名师讲堂详情路由
	{
		path: '/master_lecture_hall/details',
		name: '/master_lecture_hall_details',
		component: () => import('../views/master_lecture_hall/details.vue')
	},
	
	
	
	// 传承活动表格路由
	{
		path: '/inheritance_activities/table',
		name: '/inheritance_activities_table',
		component: () => import('../views/inheritance_activities/table.vue')
	},
	// 传承活动详情路由
	{
		path: '/inheritance_activities/view',
		name: '/inheritance_activities_view',
		component: () => import('../views/inheritance_activities/view.vue')
	},
	
		// 传承活动列表路由
	{
		path: '/inheritance_activities/list',
		name: '/inheritance_activities_list',
		component: () => import('../views/inheritance_activities/list.vue')
	},
	
		// 传承活动详情路由
	{
		path: '/inheritance_activities/details',
		name: '/inheritance_activities_details',
		component: () => import('../views/inheritance_activities/details.vue')
	},
	
	
	
	// 报名信息表格路由
	{
		path: '/enrollment_information/table',
		name: '/enrollment_information_table',
		component: () => import('../views/enrollment_information/table.vue')
	},
	// 报名信息详情路由
	{
		path: '/enrollment_information/view',
		name: '/enrollment_information_view',
		component: () => import('../views/enrollment_information/view.vue')
	},
		// 报名信息添加路由
	{
		path: '/enrollment_information/edit',
		name: '/enrollment_information_edit',
		component: () => import('../views/enrollment_information/edit.vue')
	},
	
	
	
	
	
	// 学习记录表格路由
	{
		path: '/learning_record/table',
		name: '/learning_record_table',
		component: () => import('../views/learning_record/table.vue')
	},
	// 学习记录详情路由
	{
		path: '/learning_record/view',
		name: '/learning_record_view',
		component: () => import('../views/learning_record/view.vue')
	},
	
	
	
	
	

	// 用户路由
	{
		path: '/user/index',
		name: 'user_index',
		component: () => import('../views/user/index.vue')
	},
	// 基本信息
	{
		path: '/user/info',
		name: 'user_info',
		component: () => import('../views/user/info.vue')
	},
	// 找回密码
	{
		path: '/user/password',
		name: 'user_password',
		component: () => import('../views/user/password.vue')
	},

	// 搜索
	{
		path: '/search',
		name: 'search',
		component: () => import('../views/search/index.vue')
	},
	// 局部搜索
	{
		path: '/search/details',
		name: 'search_details',
		component: () => import('../views/search/details.vue')
	}
]

const router = new VueRouter({
	mode: 'hash',
	base: process.env.BASE_URL,
	routes
})

router.afterEach((to, from, next) => {
	let title = "中医药文化宣传系统-home";
	document.title = title;
	document.logo = "中医药文化宣传系统"
})


router.beforeEach((to, from, next) => {
  window.scrollTo(0, 0);
  next();
});

export default router
