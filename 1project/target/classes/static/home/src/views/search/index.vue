<template>
  <div class="page_search search_index">
	<div class="warp">
	  <div class="container">
		<div class="row">
		  <div class="col-12">
			<div class="card_result_search">
			  <div class="title">搜索结果</div>

				<!-- 文章搜索结果 -->
			  <list_result_search
				:list="result_article"
				title="新闻资讯"
				source_table="article"
			  ></list_result_search>


						  <list_result_search
				v-if="$check_action('/ordinary_user/list', 'get')"
				:list="result_ordinary_user_user_name"
				title="普通用户用户姓名"
				source_table="ordinary_user"
			  ></list_result_search>
															  <list_result_search
				v-if="$check_action('/course_type/list', 'get')"
				:list="result_course_type_course_type"
				title="课程类型课程类型"
				source_table="course_type"
			  ></list_result_search>
									  <list_result_search
				v-if="$check_action('/online_learning/list', 'get')"
				:list="result_online_learning_course_name"
				title="在线学习课程名称"
				source_table="online_learning"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/online_learning/list', 'get')"
				:list="result_online_learning_course_type"
				title="在线学习课程类型"
				source_table="online_learning"
			  ></list_result_search>
																		  <list_result_search
				v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/list', 'get')"
				:list="result_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics"
				title="中医典籍典籍名称"
				source_table="class_nameics_of_traditional_chinese_medicine"
			  ></list_result_search>
																	  <list_result_search
				v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/list', 'get')"
				:list="result_class_nameics_of_traditional_chinese_medicine_book_author"
				title="中医典籍典籍作者"
				source_table="class_nameics_of_traditional_chinese_medicine"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/list', 'get')"
				:list="result_class_nameics_of_traditional_chinese_medicine_book_age"
				title="中医典籍成书年代"
				source_table="class_nameics_of_traditional_chinese_medicine"
			  ></list_result_search>
															  <list_result_search
				v-if="$check_action('/type_of_traditional_chinese_medicine/list', 'get')"
				:list="result_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine"
				title="中医类型中医类型"
				source_table="type_of_traditional_chinese_medicine"
			  ></list_result_search>
												  <list_result_search
				v-if="$check_action('/propaganda_of_traditional_chinese_medicine/list', 'get')"
				:list="result_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine"
				title="中医宣传中医类型"
				source_table="propaganda_of_traditional_chinese_medicine"
			  ></list_result_search>
																					  <list_result_search
				v-if="$check_action('/master_lecture_hall/list', 'get')"
				:list="result_master_lecture_hall_title_name"
				title="名师讲堂标题名称"
				source_table="master_lecture_hall"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/master_lecture_hall/list', 'get')"
				:list="result_master_lecture_hall_name_of_instructor"
				title="名师讲堂讲师姓名"
				source_table="master_lecture_hall"
			  ></list_result_search>
																					  <list_result_search
				v-if="$check_action('/inheritance_activities/list', 'get')"
				:list="result_inheritance_activities_activity_name"
				title="传承活动活动名称"
				source_table="inheritance_activities"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/inheritance_activities/list', 'get')"
				:list="result_inheritance_activities_activity_type"
				title="传承活动活动类型"
				source_table="inheritance_activities"
			  ></list_result_search>
																					  <list_result_search
				v-if="$check_action('/enrollment_information/list', 'get')"
				:list="result_enrollment_information_activity_name"
				title="报名信息活动名称"
				source_table="enrollment_information"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/enrollment_information/list', 'get')"
				:list="result_enrollment_information_activity_type"
				title="报名信息活动类型"
				source_table="enrollment_information"
			  ></list_result_search>
																																							  <list_result_search
				v-if="$check_action('/learning_record/list', 'get')"
				:list="result_learning_record_types_of_learning"
				title="学习记录学习类型"
				source_table="learning_record"
			  ></list_result_search>
												</div>
		  </div>
		</div>
	  </div>
	</div>
  </div>
</template>

<script>
import mixin from "../../mixins/page.js";
import list_result_search from "../../components/diy/list_result_search.vue";

export default {
  mixins: [mixin],
  data() {
	return {
	  "query": {
		word: "",
	  },
	  "result_article": [],
						"result_ordinary_user_user_name":[],
															"result_course_type_course_type":[],
									"result_online_learning_course_name":[],
								"result_online_learning_course_type":[],
																		"result_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics":[],
																	"result_class_nameics_of_traditional_chinese_medicine_book_author":[],
								"result_class_nameics_of_traditional_chinese_medicine_book_age":[],
															"result_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine":[],
												"result_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine":[],
																					"result_master_lecture_hall_title_name":[],
								"result_master_lecture_hall_name_of_instructor":[],
																					"result_inheritance_activities_activity_name":[],
								"result_inheritance_activities_activity_type":[],
																					"result_enrollment_information_activity_name":[],
								"result_enrollment_information_activity_type":[],
																																							"result_learning_record_types_of_learning":[],
										};
  },
  methods: {
	/**
	 * 获取文章
	 */
	get_article() {
	  this.$get("~/api/article/get_list", { page: 1, size: 10, title: this.query.word }, (json) => {
		if (json.result) {
		  this.result_article = json.result.list;
		}
	  });
	},

				/**
	 * 获取user_name
	 */
	get_ordinary_user_user_name(){
		let url = "~/api/ordinary_user/get_list";
				this.$get(url, { page: 1, size: 10, "user_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_ordinary_user_user_name = json.result.list;
			result_ordinary_user_user_name.map(o => o.title = o['user_name'])
	  			this.result_ordinary_user_user_name = result_ordinary_user_user_name
		 	}
		});
	},
													/**
	 * 获取course_type
	 */
	get_course_type_course_type(){
		let url = "~/api/course_type/get_list";
				this.$get(url, { page: 1, size: 10, "course_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_course_type_course_type = json.result.list;
			result_course_type_course_type.map(o => o.title = o['course_type'])
	  			this.result_course_type_course_type = result_course_type_course_type
		 	}
		});
	},
							/**
	 * 获取course_name
	 */
	get_online_learning_course_name(){
		let url = "~/api/online_learning/get_list";
				this.$get(url, { page: 1, size: 10, "course_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_online_learning_course_name = json.result.list;
			result_online_learning_course_name.map(o => o.title = o['course_name'])
	  			this.result_online_learning_course_name = result_online_learning_course_name
		 	}
		});
	},
						/**
	 * 获取course_type
	 */
	get_online_learning_course_type(){
		let url = "~/api/online_learning/get_list";
				this.$get(url, { page: 1, size: 10, "course_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_online_learning_course_type = json.result.list;
			result_online_learning_course_type.map(o => o.title = o['course_type'])
	  			this.result_online_learning_course_type = result_online_learning_course_type
		 	}
		});
	},
																/**
	 * 获取name_of_class_nameics
	 */
	get_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics(){
		let url = "~/api/class_nameics_of_traditional_chinese_medicine/get_list";
				this.$get(url, { page: 1, size: 10, "name_of_class_nameics": this.query.word }, (json) => {
		  if (json.result) {
			var result_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics = json.result.list;
			result_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics.map(o => o.title = o['name_of_class_nameics'])
	  			this.result_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics = result_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics
		 	}
		});
	},
															/**
	 * 获取book_author
	 */
	get_class_nameics_of_traditional_chinese_medicine_book_author(){
		let url = "~/api/class_nameics_of_traditional_chinese_medicine/get_list";
				this.$get(url, { page: 1, size: 10, "book_author": this.query.word }, (json) => {
		  if (json.result) {
			var result_class_nameics_of_traditional_chinese_medicine_book_author = json.result.list;
			result_class_nameics_of_traditional_chinese_medicine_book_author.map(o => o.title = o['book_author'])
	  			this.result_class_nameics_of_traditional_chinese_medicine_book_author = result_class_nameics_of_traditional_chinese_medicine_book_author
		 	}
		});
	},
						/**
	 * 获取book_age
	 */
	get_class_nameics_of_traditional_chinese_medicine_book_age(){
		let url = "~/api/class_nameics_of_traditional_chinese_medicine/get_list";
				this.$get(url, { page: 1, size: 10, "book_age": this.query.word }, (json) => {
		  if (json.result) {
			var result_class_nameics_of_traditional_chinese_medicine_book_age = json.result.list;
			result_class_nameics_of_traditional_chinese_medicine_book_age.map(o => o.title = o['book_age'])
	  			this.result_class_nameics_of_traditional_chinese_medicine_book_age = result_class_nameics_of_traditional_chinese_medicine_book_age
		 	}
		});
	},
													/**
	 * 获取type_of_traditional_chinese_medicine
	 */
	get_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine(){
		let url = "~/api/type_of_traditional_chinese_medicine/get_list";
				this.$get(url, { page: 1, size: 10, "type_of_traditional_chinese_medicine": this.query.word }, (json) => {
		  if (json.result) {
			var result_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine = json.result.list;
			result_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine.map(o => o.title = o['type_of_traditional_chinese_medicine'])
	  			this.result_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine = result_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine
		 	}
		});
	},
										/**
	 * 获取type_of_traditional_chinese_medicine
	 */
	get_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine(){
		let url = "~/api/propaganda_of_traditional_chinese_medicine/get_list";
				this.$get(url, { page: 1, size: 10, "type_of_traditional_chinese_medicine": this.query.word }, (json) => {
		  if (json.result) {
			var result_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine = json.result.list;
			result_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine.map(o => o.title = o['type_of_traditional_chinese_medicine'])
	  			this.result_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine = result_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine
		 	}
		});
	},
																			/**
	 * 获取title_name
	 */
	get_master_lecture_hall_title_name(){
		let url = "~/api/master_lecture_hall/get_list";
				this.$get(url, { page: 1, size: 10, "title_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_master_lecture_hall_title_name = json.result.list;
			result_master_lecture_hall_title_name.map(o => o.title = o['title_name'])
	  			this.result_master_lecture_hall_title_name = result_master_lecture_hall_title_name
		 	}
		});
	},
						/**
	 * 获取name_of_instructor
	 */
	get_master_lecture_hall_name_of_instructor(){
		let url = "~/api/master_lecture_hall/get_list";
				this.$get(url, { page: 1, size: 10, "name_of_instructor": this.query.word }, (json) => {
		  if (json.result) {
			var result_master_lecture_hall_name_of_instructor = json.result.list;
			result_master_lecture_hall_name_of_instructor.map(o => o.title = o['name_of_instructor'])
	  			this.result_master_lecture_hall_name_of_instructor = result_master_lecture_hall_name_of_instructor
		 	}
		});
	},
																			/**
	 * 获取activity_name
	 */
	get_inheritance_activities_activity_name(){
		let url = "~/api/inheritance_activities/get_list";
				this.$get(url, { page: 1, size: 10, "activity_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_inheritance_activities_activity_name = json.result.list;
			result_inheritance_activities_activity_name.map(o => o.title = o['activity_name'])
	  			this.result_inheritance_activities_activity_name = result_inheritance_activities_activity_name
		 	}
		});
	},
						/**
	 * 获取activity_type
	 */
	get_inheritance_activities_activity_type(){
		let url = "~/api/inheritance_activities/get_list";
				this.$get(url, { page: 1, size: 10, "activity_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_inheritance_activities_activity_type = json.result.list;
			result_inheritance_activities_activity_type.map(o => o.title = o['activity_type'])
	  			this.result_inheritance_activities_activity_type = result_inheritance_activities_activity_type
		 	}
		});
	},
																			/**
	 * 获取activity_name
	 */
	get_enrollment_information_activity_name(){
		let url = "~/api/enrollment_information/get_list";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "activity_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_enrollment_information_activity_name = json.result.list;
			result_enrollment_information_activity_name.map(o => o.title = o['activity_name'])
	  			this.result_enrollment_information_activity_name = result_enrollment_information_activity_name
		 	}
		});
	},
						/**
	 * 获取activity_type
	 */
	get_enrollment_information_activity_type(){
		let url = "~/api/enrollment_information/get_list";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "activity_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_enrollment_information_activity_type = json.result.list;
			result_enrollment_information_activity_type.map(o => o.title = o['activity_type'])
	  			this.result_enrollment_information_activity_type = result_enrollment_information_activity_type
		 	}
		});
	},
																																					/**
	 * 获取types_of_learning
	 */
	get_learning_record_types_of_learning(){
		let url = "~/api/learning_record/get_list";
				this.$get(url, { page: 1, size: 10, "types_of_learning": this.query.word }, (json) => {
		  if (json.result) {
			var result_learning_record_types_of_learning = json.result.list;
			result_learning_record_types_of_learning.map(o => o.title = o['types_of_learning'])
	  			this.result_learning_record_types_of_learning = result_learning_record_types_of_learning
		 	}
		});
	},
									
  },
  components: { list_result_search },
	created(){
    this.query.word = this.$route.query.word || "";
  },
  mounted() {
	this.get_article();
					this.get_ordinary_user_user_name();
														this.get_course_type_course_type();
								this.get_online_learning_course_name();
							this.get_online_learning_course_type();
																	this.get_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics();
																this.get_class_nameics_of_traditional_chinese_medicine_book_author();
							this.get_class_nameics_of_traditional_chinese_medicine_book_age();
														this.get_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine();
											this.get_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine();
																				this.get_master_lecture_hall_title_name();
							this.get_master_lecture_hall_name_of_instructor();
																				this.get_inheritance_activities_activity_name();
							this.get_inheritance_activities_activity_type();
																				this.get_enrollment_information_activity_name();
							this.get_enrollment_information_activity_type();
																																						this.get_learning_record_types_of_learning();
									  },
  watch: {
	$route() {
	  $.push(this.query, this.$route.query);
	  this.get_article();
				  this.get_ordinary_user_user_name();
													  this.get_course_type_course_type();
							  this.get_online_learning_course_name();
						  this.get_online_learning_course_type();
																  this.get_class_nameics_of_traditional_chinese_medicine_name_of_class_nameics();
															  this.get_class_nameics_of_traditional_chinese_medicine_book_author();
						  this.get_class_nameics_of_traditional_chinese_medicine_book_age();
													  this.get_type_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine();
										  this.get_propaganda_of_traditional_chinese_medicine_type_of_traditional_chinese_medicine();
																			  this.get_master_lecture_hall_title_name();
						  this.get_master_lecture_hall_name_of_instructor();
																			  this.get_inheritance_activities_activity_name();
						  this.get_inheritance_activities_activity_type();
																			  this.get_enrollment_information_activity_name();
						  this.get_enrollment_information_activity_type();
																																					  this.get_learning_record_types_of_learning();
										},
  },
};
</script>

<style scoped>
.card_search {
  text-align: center;
}
.card_result_search>.title {
  text-align: center;
  padding: 10px 0;
}
</style>
