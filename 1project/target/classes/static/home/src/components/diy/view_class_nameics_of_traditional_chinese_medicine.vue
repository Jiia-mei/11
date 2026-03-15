<template>
	<el-main class="bg edit_wrap">
		<el-form ref="form" :model="form" :rules="rules" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce">
												<el-col v-if="$check_field('get','name_of_class_nameics') || $check_field('add','name_of_class_nameics') || $check_field('set','name_of_class_nameics')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="典籍名称" prop="name_of_class_nameics">
												<el-input id="name_of_class_nameics" v-model="form['name_of_class_nameics']" placeholder="请输入典籍名称"
							v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','name_of_class_nameics')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','name_of_class_nameics'))" :disabled="disabledObj['name_of_class_nameics_isDisabled']">
									</el-input>
					<div v-else-if="$check_field('get','name_of_class_nameics')">
						{{form['name_of_class_nameics']}}
									</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','class_nameification_of_class_nameical_books') || $check_field('add','class_nameification_of_class_nameical_books') || $check_field('set','class_nameification_of_class_nameical_books')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="典籍分类" prop="class_nameification_of_class_nameical_books">
												<el-input id="class_nameification_of_class_nameical_books" v-model="form['class_nameification_of_class_nameical_books']" placeholder="请输入典籍分类"
							v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','class_nameification_of_class_nameical_books')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','class_nameification_of_class_nameical_books'))" :disabled="disabledObj['class_nameification_of_class_nameical_books_isDisabled']">
									</el-input>
					<div v-else-if="$check_field('get','class_nameification_of_class_nameical_books')">
						{{form['class_nameification_of_class_nameical_books']}}
									</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','cover_image') || $check_field('add','cover_image') || $check_field('set','cover_image')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="封面图片" prop="cover_image">
								<el-upload :disabled="disabledObj['cover_image_isDisabled']" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_cover_image"
						:show-file-list="false" v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','cover_image')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','cover_image'))">
						<img id="cover_image" v-if="form['cover_image']" :src="$fullUrl(form['cover_image'])" class="avatar">
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
					<el-image v-else-if="$check_field('get','cover_image')" style="width: 100px; height: 100px"
						:src="$fullUrl(form['cover_image'])" :preview-src-list="[$fullUrl(form['cover_image'])]">
						<div slot="error" class="image-slot">
							<img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
						</div>
					</el-image>
										</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','annexes_of_class_nameical_books') || $check_field('add','annexes_of_class_nameical_books') || $check_field('set','annexes_of_class_nameical_books')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="典籍附件" prop="annexes_of_class_nameical_books">
												<div v-if="disabledObj['annexes_of_class_nameical_books_isDisabled']">
						<div v-if="$check_field('get','annexes_of_class_nameical_books')">
							<el-button type="primary" @click="$download($fullUrl(form['annexes_of_class_nameical_books']),form['annexes_of_class_nameical_books'])">下载<i
									class="el-icon-download el-icon--right"></i></el-button>
						</div>
					</div>
					<div v-else>
						<el-upload v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','annexes_of_class_nameical_books')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','annexes_of_class_nameical_books'))" class="upload-demo" :file-list="annexes_of_class_nameical_books_FileList" :on-preview="openPreview" :on-remove="annexes_of_class_nameical_booksRemove" drag
								   action="" style="max-width: 300px;width: 100%;" :http-request="upload_annexes_of_class_nameical_books" :limit="1" accept="">
							<i class="el-icon-upload"></i>
							<div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
						</el-upload>
						<div v-else-if="$check_field('get','annexes_of_class_nameical_books')">
							<el-button type="primary" @click="$download($fullUrl(form['annexes_of_class_nameical_books']),form['annexes_of_class_nameical_books'])">下载<i
									class="el-icon-download el-icon--right"></i></el-button>
						</div>
					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','book_author') || $check_field('add','book_author') || $check_field('set','book_author')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="典籍作者" prop="book_author">
												<el-input id="book_author" v-model="form['book_author']" placeholder="请输入典籍作者"
							v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','book_author')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','book_author'))" :disabled="disabledObj['book_author_isDisabled']">
									</el-input>
					<div v-else-if="$check_field('get','book_author')">
						{{form['book_author']}}
									</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','book_age') || $check_field('add','book_age') || $check_field('set','book_age')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="成书年代" prop="book_age">
												<el-input id="book_age" v-model="form['book_age']" placeholder="请输入成书年代"
							v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','book_age')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','book_age'))" :disabled="disabledObj['book_age_isDisabled']">
									</el-input>
					<div v-else-if="$check_field('get','book_age')">
						{{form['book_age']}}
									</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','main_contents') || $check_field('add','main_contents') || $check_field('set','main_contents')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="主要内容" prop="main_contents">
								<el-input type="textarea" id="main_contents" v-model="form['main_contents']" placeholder="请输入主要内容"
						v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','main_contents')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','main_contents'))" :disabled="disabledObj['main_contents_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','main_contents')">{{form['main_contents']}}</div>
										</el-form-item>
			</el-col>
													<el-col v-if="$check_field('get','academic_value') || $check_field('add','academic_value') || $check_field('set','academic_value')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
				<el-form-item label="学术价值" prop="academic_value">
					<!-- <quill-editor v-model.number="form['academic_value']"
						v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','academic_value')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','academic_value')) ">
					</quill-editor> -->
					<ai_editor
						v-if="(form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('set','academic_value')) || (!form['class_nameics_of_traditional_chinese_medicine_id'] && $check_field('add','academic_value'))"
						class="editor el_form_editor_warp"
						:details="form.academic_value"
						:form="form"
						@blur_comment="blur_comment_academic_value"
						@update_comment="update_comment_academic_value"
						:publish_flag="false" />
					<div v-else-if="$check_field('get','academic_value')" v-html="form['academic_value']"></div>
				</el-form-item>
			</el-col>
						
	
	
	
		
		
	
	
	
		
			</el-row>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/view','set') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','add')">
					<el-button type="primary" @click="submit()">提交</el-button>
					<el-button @click="cancel()">取消</el-button>
				</el-form-item>
				<el-form-item v-else>
					<el-button @click="cancel()">返回</el-button>
				</el-form-item>
			</el-col>

		</el-form>
	</el-main>
</template>

<script>
	import mixin from "@/mixins/page.js";
								                
	export default {
		mixins: [mixin],
		components: {
																																												},
		data() {
			return {
				field: "class_nameics_of_traditional_chinese_medicine_id",
				url_add: "~/api/class_nameics_of_traditional_chinese_medicine/add?",
				url_set: "~/api/class_nameics_of_traditional_chinese_medicine/set?",
				url_get_obj: "~/api/class_nameics_of_traditional_chinese_medicine/get_obj?",
				url_get_list: "~/api/class_nameics_of_traditional_chinese_medicine/get_list?",
				url_upload: "~/api/class_nameics_of_traditional_chinese_medicine/upload?",

				query: {
					"class_nameics_of_traditional_chinese_medicine_id": 0,
				},
				rules: {
																																																																																},
				form: {
								"name_of_class_nameics":  '', // 典籍名称
										"class_nameification_of_class_nameical_books":  '', // 典籍分类
										"cover_image":  '', // 封面图片
										"annexes_of_class_nameical_books":  '', // 典籍附件
										"book_author":  '', // 典籍作者
										"book_age":  '', // 成书年代
										"main_contents":  '', // 主要内容
										"academic_value":  '', // 学术价值
												"class_nameics_of_traditional_chinese_medicine_id": 0, // ID
													"create_by": this.$store.state.user.user_id,
						},
				disabledObj:{
								"name_of_class_nameics_isDisabled": false,
										"class_nameification_of_class_nameical_books_isDisabled": false,
										"cover_image_isDisabled": false,
										"annexes_of_class_nameical_books_isDisabled": false,
										"book_author_isDisabled": false,
										"book_age_isDisabled": false,
										"main_contents_isDisabled": false,
										"academic_value_isDisabled": false,
										},


																											annexes_of_class_nameical_books_FileList: [],
																																		
											}
		},
		computed: {
			aiForm() {
				let form = {
																																																																																};
				return form;
			},
				},
		methods: {
																	  openPreview(file) {
	    window.open(file.url)
	  },
		
	
					
	
							/**
			 * 上传封面图片
			 * @param {Object} param 图片参数
			 */
			upload_cover_image(param){
									this.uploadFile(param.file, "cover_image");
								},
		
	
							/**
			 * 上传典籍附件
			 * @param {Object} param 文件参数
			 */
			upload_annexes_of_class_nameical_books(param){
									this.uploadFile(param.file, "annexes_of_class_nameical_books");
								},
					annexes_of_class_nameical_booksRemove() {
			  this.annexes_of_class_nameical_books_FileList = []
			  this.form.annexes_of_class_nameical_books = ""
			},
	
	
					
	
					
	
					
	
					
	
			
			/**
			 * 获取对象之前
			 * @param {Object} param
			 */
			get_obj_before(param) {
				var form = "";
																																																	if(this.form && form){
					Object.keys(this.form).forEach(key => {
						Object.keys(form).forEach(dbKey => {
							// if(dbKey === "charging_standard"){
							// 	this.form['charging_rules'] = form[dbKey];
							// 	this.disabledObj['charging_rules_isDisabled'] = true;
							// };
							if(key === dbKey){
								this.disabledObj[key+'_isDisabled'] = true;
								this.form[key] = form[dbKey]
							}
							if(dbKey === "source_table"){
								this.form['source_table'] = form[dbKey];
							}
							if(dbKey === "source_id"){
								this.form['source_id'] = form[dbKey];
							}
							if(dbKey === "source_user_id"){
								this.form['source_user_id'] = form[dbKey];
							}
						})
					})
				}
																				$.db.del("form");
				return param;
			},

			/**
			 * 获取对象之后
			 * @param {Object} json
			 * @param {Object} func
			 */
			async get_obj_after(json, func){
				if (json.result && json.result.obj) {
					const obj = json.result.obj;
				}

																																this.annexes_of_class_nameical_books_FileList = []
				if (json.result.obj["annexes_of_class_nameical_books"]) {
				    this.annexes_of_class_nameical_books_FileList = [
				        {
				            url: this.$fullUrl(json.result.obj['annexes_of_class_nameical_books']),
				            name: json.result.obj['annexes_of_class_nameical_books'],
				        },
				    ];
				}
																																					


			},

																																																														async submit(param, func){
								if (!param) {
					param = this.form;
				}
				if(!this.form.class_nameics_of_traditional_chinese_medicine_id){
					param.create_by = this.$store.state.user.user_id;
				}else{
					delete param.create_by;
				}
																var pm = this.events("submit_before", Object.assign({}, param)) || param;
				var msg = await this.events("submit_check", pm);
				var ret;

			
				if (msg) {
					this.$toast(msg, 'danger');
				} else {
																																																																								let submitForm = JSON.parse(JSON.stringify(pm));
								ret = this.events("submit_main", submitForm, func);
				}
				return ret;
			},
					submit_after(json, func) {
						let path = this.$route.fullPath
						let skip_Path  = path.replace('/view','/table')
						if(!this.form.class_nameics_of_traditional_chinese_medicine_id){
										  		  		  				  		  		  				  		  		  				  		  		  				  		  		  				  		  		  				  		  		  				  		  		  				  		  		  				  		  		  											setTimeout(() => {
								this.$router.push(skip_Path);
							}, 1000);
						}else{
							this.$router.push(skip_Path);
						}
					},
			/**
			 * 提交前验证事件
			 * @param {Object} 请求参数
			 * @return {String} 验证成功返回null, 失败返回错误提示
			 */
			async submit_check(param) {
																																																																																															var main_contents_SensitiveWords = await this.filterSensitiveWords(param.main_contents)
			if(main_contents_SensitiveWords.length > 0){
				return '主要内容中包含敏感词: ' + main_contents_SensitiveWords.join(',')
			}
																		var academic_value_SensitiveWords = await this.filterSensitiveWords(param.academic_value)
			if(academic_value_SensitiveWords.length > 0){
				return '学术价值中包含敏感词: ' + academic_value_SensitiveWords.join(',')
			}
								return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/class_nameics_of_traditional_chinese_medicine/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/class_nameics_of_traditional_chinese_medicine/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/class_nameics_of_traditional_chinese_medicine/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/class_nameics_of_traditional_chinese_medicine/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/class_nameics_of_traditional_chinese_medicine/view','get');
					console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
				}

				console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

				return bl;
			},
			/**
			 * 上传文件
			 * @param {Object} param
			 */
			uploadimg(param) {
				this.uploadFile(param.file, "avatar");
			},
																																									blur_comment_academic_value(data) {
				this.form['academic_value'] = data;
			},
			update_comment_academic_value(data) {
				this.form['academic_value'] = data;
			},
							},
		created() {
																																		},
	}
</script>

<style>
	.avatar-uploader .el-upload {
		border: 1px dashed #d9d9d9;
		border-radius: 6px;
		cursor: pointer;
		position: relative;
		overflow: hidden;
	}

	.avatar-uploader .el-upload:hover {
		border-color: #409EFF;
	}

	.avatar-uploader-icon {
		font-size: 28px;
		color: #8c939d;
		width: 178px;
		height: 178px;
		line-height: 178px;
		text-align: center;
	}

	.avatar {
		width: 178px;
		height: 178px;
		display: block;
	}
	
	.img_multiple{
		overflow: hidden;
	}
	.img_multiple .img_block{
		float: left;
		margin-right: 5px;
		margin-bottom: 5px;
		position: relative;
	}
	.img_multiple .img_block img{
		height: 100px;
		width: auto;
	}
	.img_multiple .img_del{
		position: absolute;
		top: 5px;
		right: 5px;
		width: 20px;
		height: 20px;
		background: #0000008a;
		color: #fff;
		line-height: 20px;
		text-align: center;
		border-radius: 100%;
		cursor: pointer;
	}





	.check-item-list {
		width: 100%;
	}
	.check-item-list .check-item-li .check-item {
		width: 100%;
		height: 70px;
		display: flex;
		flex-direction: row;
		align-items: center;
		padding: 0 10px;
		box-sizing: border-box;
		background-color: #fff;
		line-height: 100%;
		position: relative;
		margin: 10px 0;
		border: 1px solid #000;
	}
	.check-item-list .check-item-li .check-item .image-container {
		display: block;
		width: 50px;
		height: 50px;
	}
	.check-item-list .check-item-li .check-item .check-item-title {
		width: 60%;
		margin-left: 10px;
	}
	.check-item-list .check-item-li .check-item .check-item-title > p:nth-child(1) {
		font-weight: bold;
		margin-bottom: 10px;
		text-align: left;
		font-size: 16px;
	}
	.check-item-list .check-item-li .check-item .check-item-title > p:nth-child(2) {
		width: 100%;
		overflow: hidden;
		text-overflow: ellipsis;
		white-space: nowrap;
	}
	.check-item-list .check-item-li .check-item .check-item-btn {
		margin-left: auto;
		display: flex;
		flex-direction: row;
		align-items: center;
	}
	.check-item-list .check-item-li .check-item-form {
		width: 100%;
		background-color: #fff;
		margin-top: 10px;
		padding: 10px 0;
		box-sizing: border-box;
	}
	.check-item-list .check-item-li .check-item-form form {
		margin: 0 auto !important;
	}
	.check-item-list .check-item-li .check-item-form form .el-form-item {
		margin-bottom: 15px;
	}
	.check-item-list .check-item-li .check-item-complete {
		border: 1px solid #409eff;
		overflow: hidden;
	}
	.check-item-list .check-item-li .check-item-complete:before {
		content: "";
		position: absolute;
		right: 0;
		top: 0;
		border: 15px solid #409eff;
		border-bottom-color: transparent;
		border-left-color: transparent;
	}
	.check-item-list .check-item-li .check-item-complete:after {
		content: "";
		width: 8px;
		height: 4px;
		position: absolute;
		right: 3px;
		top: 3px;
		border: 2px solid #fff;
		border-bottom-color: transparent;
		border-left-color: transparent;
		transform: rotate(135deg);
	}
	.ccc {
		color: #ccc;
	}
	.image-slot {
		width: 100%;
		height: 100%;
		display: flex;
		justify-content: center;
		align-items: center;
		color: #ccc;
		font-size: 24px;
	}
</style>
