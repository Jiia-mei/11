import Vue from 'vue';
import VueRouter from 'vue-router';
import index from '../views/index.vue';
import login from '../views/login.vue';
import forgot from '../views/forgot.vue';
Vue.use(VueRouter)

const routes = [
    // 主页
    {
        path: '/',
        name: 'index',
        component: index,
        meta: {
            index: 0,
            title: '首页'
        }
    },

    // 登录
    {
        path: '/login',
        name: 'login',
        component: login,
        meta: {
            index: 0,
            title: '登录'
        }
    },
    {
        path: "/filePreview",
        name: "filePreview",
        component: () => import("../views/filePreview/filePreview.vue"),
        meta: {
            title: "文件预览",
        },
    },
                                        
    
	    
    // 忘记密码
    {
        path: '/forgot',
        name: "forgot",
        component: forgot,
        meta: {
            index: 0,
            title: '忘记密码'
        }
    },

    // 修改密码
    {
        path: '/user/password',
        name: "password",
        component: () => import("../views/user/password.vue"),
        meta: {
            index: 0,
            title: '修改密码'
        }
    },

            // 权限路由
        {
            path: '/auth/table',
            name: 'auth_table',
            component: () => import('../views/auth/table.vue'),
            meta: {
                index: 0,
                title: '权限列表'
            }
        },
        {
            path: '/auth/view',
            name: 'auth_view',
            component: () => import('../views/auth/view.vue'),
            meta: {
                index: 0,
                title: '权限详情'
            }
        },
    
    
                // 轮播图路由
        {
            path: '/slides/table',
            name: 'slides_table',
            component: () => import('../views/slides/table.vue'),
            meta: {
                index: 0,
                title: '轮播图列表'
            }
        },
        {
            path: '/slides/view',
            name: 'slides_view',
            component: () => import('../views/slides/view.vue'),
            meta: {
                index: 0,
                title: '轮播图详情'
            }
        },
                    // 文章路由
            {
                path: '/article/table',
                name: 'article_table',
                component: () => import('../views/article/table.vue'),
                meta: {
                    index: 0,
                    title: '新闻资讯列表'
                }
            },
            {
                path: '/article/view',
                name: 'article_view',
                component: () => import('../views/article/view.vue'),
                meta: {
                    index: 0,
                    title: '新闻资讯详情'
                }
            },

            // 文章分类路由
            {
                path: '/article_type/table',
                name: 'article_type_table',
                component: () => import('../views/article_type/table.vue'),
                meta: {
                    index: 0,
                    title: '新闻资讯分类列表'
                }
            },
            {
                path: '/article_type/view',
                name: 'article_type_view',
                component: () => import('../views/article_type/view.vue'),
                meta: {
                    index: 0,
                    title: '新闻资讯分类详情'
                }
            },
                            
    
    
            // 公告路由
        {
            path: '/notice/table',
            name: 'notice_table',
            component: () => import('../views/notice/table.vue'),
            meta: {
                index: 0,
                title: '网站公告列表'
            }
        },
        {
            path: '/notice/view',
            name: 'notice_view',
            component: () => import('../views/notice/view.vue'),
            meta: {
                index: 0,
                title: '网站公告详情'
            }
        },
                // 考试路由
        {
            path: '/exam/table',
            name: 'exam_table',
            component: () => import('../views/exam/table.vue'),
            meta: {
                index: 0,
                title: '在线测试'
            }
        },
        {
            path: '/exam/view',
            name: 'exam_view',
            component: () => import('../views/exam/view.vue'),
            meta: {
                index: 0,
                title: '考试详情'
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
            path: '/answer_view/view',
            name: 'answer_view_view',
            component: () => import('../views/exam/answer_view.vue'),
            meta: {
                index: 0,
                title: '答题'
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
            path: "/log_table/table",
            name: "log_table_table",
            component: () => import("../views/exam/log_table.vue"),
            meta: {
                index: 0,
                title: "考试记录",
            },
        },
        {
            path: "/log_view/view",
            name: "log_view_view",
            component: () => import("../views/exam/log_view.vue"),
            meta: {
                index: 0,
                title: "记录详情",
            },
        },
        	        
            // 评论路由
        {
            path: '/comment/table',
            name: 'comment_table',
            component: () => import('../views/comment/table.vue'),
            meta: {
                index: 0,
                title: '评论列表'
            }
        },
        {
            path: '/comment/view',
            name: 'comment_view',
            component: () => import('../views/comment/view.vue'),
            meta: {
                index: 0,
                title: '评论详情'
            }
        },
        	            // 普通用户路由
        {
            path: '/ordinary_user/table',
            name: 'ordinary_user_table',
            component: () => import('../views/ordinary_user/table.vue'),
            meta: {
                index: 0,
                title: '普通用户列表'
            }
        },
        {
            path: '/ordinary_user/view',
            name: 'ordinary_user_view',
            component: () => import('../views/ordinary_user/view.vue'),
            meta: {
                index: 0,
                title: '普通用户详情'
            }
        },
		                				            // 课程类型路由
        {
            path: '/course_type/table',
            name: 'course_type_table',
            component: () => import('../views/course_type/table.vue'),
            meta: {
                index: 0,
                title: '课程类型列表'
            }
        },
        {
            path: '/course_type/view',
            name: 'course_type_view',
            component: () => import('../views/course_type/view.vue'),
            meta: {
                index: 0,
                title: '课程类型详情'
            }
        },
		                				            // 在线学习路由
        {
            path: '/online_learning/table',
            name: 'online_learning_table',
            component: () => import('../views/online_learning/table.vue'),
            meta: {
                index: 0,
                title: '在线学习列表'
            }
        },
        {
            path: '/online_learning/view',
            name: 'online_learning_view',
            component: () => import('../views/online_learning/view.vue'),
            meta: {
                index: 0,
                title: '在线学习详情'
            }
        },
		                				            // 中医典籍路由
        {
            path: '/class_nameics_of_traditional_chinese_medicine/table',
            name: 'class_nameics_of_traditional_chinese_medicine_table',
            component: () => import('../views/class_nameics_of_traditional_chinese_medicine/table.vue'),
            meta: {
                index: 0,
                title: '中医典籍列表'
            }
        },
        {
            path: '/class_nameics_of_traditional_chinese_medicine/view',
            name: 'class_nameics_of_traditional_chinese_medicine_view',
            component: () => import('../views/class_nameics_of_traditional_chinese_medicine/view.vue'),
            meta: {
                index: 0,
                title: '中医典籍详情'
            }
        },
		                				            // 中医类型路由
        {
            path: '/type_of_traditional_chinese_medicine/table',
            name: 'type_of_traditional_chinese_medicine_table',
            component: () => import('../views/type_of_traditional_chinese_medicine/table.vue'),
            meta: {
                index: 0,
                title: '中医类型列表'
            }
        },
        {
            path: '/type_of_traditional_chinese_medicine/view',
            name: 'type_of_traditional_chinese_medicine_view',
            component: () => import('../views/type_of_traditional_chinese_medicine/view.vue'),
            meta: {
                index: 0,
                title: '中医类型详情'
            }
        },
		                				            // 中医宣传路由
        {
            path: '/propaganda_of_traditional_chinese_medicine/table',
            name: 'propaganda_of_traditional_chinese_medicine_table',
            component: () => import('../views/propaganda_of_traditional_chinese_medicine/table.vue'),
            meta: {
                index: 0,
                title: '中医宣传列表'
            }
        },
        {
            path: '/propaganda_of_traditional_chinese_medicine/view',
            name: 'propaganda_of_traditional_chinese_medicine_view',
            component: () => import('../views/propaganda_of_traditional_chinese_medicine/view.vue'),
            meta: {
                index: 0,
                title: '中医宣传详情'
            }
        },
		                				            // 名师讲堂路由
        {
            path: '/master_lecture_hall/table',
            name: 'master_lecture_hall_table',
            component: () => import('../views/master_lecture_hall/table.vue'),
            meta: {
                index: 0,
                title: '名师讲堂列表'
            }
        },
        {
            path: '/master_lecture_hall/view',
            name: 'master_lecture_hall_view',
            component: () => import('../views/master_lecture_hall/view.vue'),
            meta: {
                index: 0,
                title: '名师讲堂详情'
            }
        },
		                				            // 传承活动路由
        {
            path: '/inheritance_activities/table',
            name: 'inheritance_activities_table',
            component: () => import('../views/inheritance_activities/table.vue'),
            meta: {
                index: 0,
                title: '传承活动列表'
            }
        },
        {
            path: '/inheritance_activities/view',
            name: 'inheritance_activities_view',
            component: () => import('../views/inheritance_activities/view.vue'),
            meta: {
                index: 0,
                title: '传承活动详情'
            }
        },
		                				            // 报名信息路由
        {
            path: '/enrollment_information/table',
            name: 'enrollment_information_table',
            component: () => import('../views/enrollment_information/table.vue'),
            meta: {
                index: 0,
                title: '报名信息列表'
            }
        },
        {
            path: '/enrollment_information/view',
            name: 'enrollment_information_view',
            component: () => import('../views/enrollment_information/view.vue'),
            meta: {
                index: 0,
                title: '报名信息详情'
            }
        },
		                				            // 学习记录路由
        {
            path: '/learning_record/table',
            name: 'learning_record_table',
            component: () => import('../views/learning_record/table.vue'),
            meta: {
                index: 0,
                title: '学习记录列表'
            }
        },
        {
            path: '/learning_record/view',
            name: 'learning_record_view',
            component: () => import('../views/learning_record/view.vue'),
            meta: {
                index: 0,
                title: '学习记录详情'
            }
        },
		                				    			// 操作日志路由
		{
		    path: '/operation_log/table',
		    name: 'operation_log_table',
		    component: () => import('../views/operation_log/table.vue'),
		    meta: {
		        index: 0,
		        title: '操作日志'
		    }
		},
	        // 用户路由
    {
        path: '/user/table',
        name: 'user_table',
        component: () => import('../views/user/table.vue'),
        meta: {
            index: 0,
            title: '用户列表'
        }
    },
    {
        path: '/user/view',
        name: 'user_view',
        component: () => import('../views/user/view.vue'),
        meta: {
            index: 0,
            title: '用户详情'
        }
    },
    {
        path: '/user/info',
        name: 'user_info',
        component: () => import('../views/user/info.vue'),
        meta: {
            index: 0,
            title: '个人信息'
        }
    },
    // 用户组路由
    {
        path: '/user_group/table',
        name: 'user_group_table',
        component: () => import('../views/user_group/table.vue'),
        meta: {
            index: 0,
            title: '用户组列表'
        }
    },
    {
        path: '/user_group/view',
        name: 'user_group_view',
        component: () => import('../views/user_group/view.vue'),
        meta: {
            index: 0,
            title: '用户组详情'
        }
    }
]

const router = new VueRouter({
    mode: 'hash',
    base: process.env.BASE_URL,
    routes
})

router.beforeEach((to, from, next) => {
    let token = to.query.token;
    if (token) {
        $.db.set("token", token, 120);
    }
    next();
})

router.afterEach((to, from, next) => {
    let title = "中医药文化宣传系统-admin";
    document.title = title;
})

// 解决重载报错
const VueRouterPush = VueRouter.prototype.push;
VueRouter.prototype.push = function push(location) {
  return VueRouterPush.call(this, location).catch((err) => err);
};

export default router
