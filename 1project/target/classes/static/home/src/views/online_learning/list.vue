<template>
	<div class="diy_list page_online_learning" id="online_learning_list">
		<div class="warp">
			<div class="container diy_list_container">
				<div class="diy_list_title">
					<div class="col">
						<span class="title">在线学习列表</span>
					</div>
				</div>
				<div class="leis_box"> 
				<div class="iudis_box">
			
				<div class="row diy_list_search">
					<div class="col">
						<!-- 搜索栏 -->
						<div class="view Search">
							<span class="diy_list_search_title">关键字搜索：</span>
																															<b-form-input size="sm" class="mr-sm-2" placeholder="课程名称搜索" v-model="query['course_name']" />
																																														<b-form-input size="sm" class="mr-sm-2" placeholder="课程类型搜索" v-model="query['course_type']" />
																																																																									<b-button size="sm" @click="search()" >
								<b-icon icon="search"/>
							</b-button>
						</div>
						<!-- /搜索栏 -->
					</div>
				</div>
				<div class="diy_list_select_box">
					<span class="diy_list_select_title">下拉搜索：</span>
						<div class="diy_list_dropdown_box">
						<div class="col">
							<!-- 筛选 -->
							<div class="view sift">
															<el-cascader v-model="course_type_value" :options="list_course_type" :show-all-levels="false"
									:props="course_type_cascader" placeholder="课程类型"  @change="handle_course_type_change">
								</el-cascader>
														<!-- 排序 -->
								<el-select v-model="selectedSortValue" placeholder="排序" @change="set_sort">
									<el-option v-for="item in list_sort" :key="item.value" :label="item.name" :value="item.value"></el-option>
								</el-select>
							</div>
							<!-- /筛选 -->
						</div>
					</div>
				
				</div>
							</div>
				<div class="row diy_list_box">
					<div class="col">
						<!-- 列表 -->
												<list_online_learning ref="online_learning" :list="list" />
												<!-- /列表 -->
					</div>
				</div>
	</div>
	<!-- 大盒子结尾 -->
				<div class="row diy_list_page_box">
					<div class="col overflow-auto flex_cc">
						<!-- 分页器 -->
<!--						<diy_pager v-model="query['page']" :size="query['size']" :count="count" v-on:toPage="toPage" v-on:toSize="toSize" ></diy_pager>-->
            <b-pagination
                v-model="query.page"
                :total-rows="count"
                :per-page="query.size"
                @change="goToPage"
            />
						<!-- /分页器 -->
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import list_online_learning from "@/components/diy/list_online_learning.vue";
	import diy_pager from "@/components/diy/diy_pager";
	import mixin from "@/mixins/page.js";

	export default {
		mixins: [mixin],
		components: {
			diy_pager,
			list_online_learning,
		},
		data() {
			return {
				url_get_list: "~/api/online_learning/get_list",

				// 查询条件
				query: {
					keyword: "",
					page: 1,
					size: 12,
								"course_name": "", // 课程名称
											"course_type": "", // 课程类型
										},
											course_type_value: '全部',
				course_type_cascader: {
					value: 'course_type',
					label: 'course_type',
					children: 'children',
					emitPath: false,
					expandTrigger: 'hover',
				},
										selectedSortValue: '',
				// 排序内容
				list_sort: [{
						name: "创建时间从高到低",
						value: "create_time desc",
					},
					{
						name: "创建时间从低到高",
						value: "create_time asc",
					},
					{
						name: "更新时间从高到低",
						value: "update_time desc",
					},
					{
						name: "更新时间从低到高",
						value: "update_time asc",
					},
									],

							// 课程类型列表
				"list_course_type": [""],
								
			}
		},
		methods: {
      get_list_before(param) {
      },
			/**
			 * 筛选选择
			 */
			filter_set(o,key) {
			    if (o == "全部") {
			        this.query[key] = "";
			    } else {
			        this.query[key] = o;
			    }
			    this.search();
			},

			/**
			 * 排序
			 */
			set_sort(o) {
			    this.query.orderby = o;
			    this.search();
			},
				/**
				 * 获取列表后
				 * @param {Object} json
				 * @param {Object} func
				 */
				get_list_after(json ,func){
					
				},
										/**
			 * 获取课程类型列表
			 */
			async get_list_course_type() {
				var json = await this.$get("~/api/course_type/get_list?");
				if (json.result) {
					const hasFatherId = json.result.list.some(item => 'father_id' in item);
					let classificationTree = []
					if (hasFatherId) {
						classificationTree = this.build_course_type_tree(json.result.list, 0);
					} else {
						classificationTree = json.result.list;
					}
					this.list_course_type = [
						{
							course_type: '全部',
						},
						...classificationTree
					];
				} else if (json.error) {
					console.log(json.error);
				}
			},
			build_course_type_tree(list, fatherId) {
				const tree = [];
				for (let item of list) {
					if (item.father_id === fatherId) {
						const children = this.build_course_type_tree(list, item.course_type_id);
						if (children.length > 0) {
							item.children = children;
						}
						tree.push(item);
					}
				}
				return tree;
			},
			handle_course_type_change(value) {
				if (value && value !== '全部') {
					this.query.course_type = value;
				} else {
					this.query.course_type = '';
				}
				this.search();
			},
							/**
			 * 筛选
			 */
												filter_course_type(o) {
				if (o == "全部") {
					this.query["course_type"] = "";
				} else {
					this.query["course_type"] = o;
				}
				this.search();
			},
											/**
			 * 重置
			 */
			reset() {
							this.query.course_name = ""
										this.query.course_type = ""
										this.search();
			},

			// 返回条数
			toSize(i){
				this.query.size = i;
				this.first();
			},

			// 返回页数
			toPage(i){
				this.query.page = i;
				this.first();
			},

      goToPage(v){
        this.query.page = v;
        this.goToNew(v)
      },

		},
		computed: {
		},
		created() {
						/**
			 * 获取课程类型列表
			 */
			this.get_list_course_type();
										}
	}
</script>

<style>
.el-date-editor--datetimerange.el-input, .el-date-editor--datetimerange.el-input__inner,.el-date-editor--daterange.el-input, .el-date-editor--daterange.el-input__inner, .el-date-editor--timerange.el-input, .el-date-editor--timerange.el-input__inner{
	width: 100%;
}
.el-date-editor .el-range-separator{
	width: 11% !important;
}
.num_range {
  display: flex;
  align-items: center;
}

.num_range_span {
  font-size: 28px;
}
</style>
