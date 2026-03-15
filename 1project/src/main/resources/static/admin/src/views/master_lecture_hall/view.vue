<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
												<el-col v-if="$check_field('get','title_name') || $check_field('add','title_name') || $check_field('set','title_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="标题名称" prop="title_name">
															<el-input id="title_name" v-model="form['title_name']" placeholder="请输入标题名称"
							  v-if="(form['master_lecture_hall_id'] && $check_field('set','title_name')) || (!form['master_lecture_hall_id'] && $check_field('add','title_name'))" :disabled="disabledObj['title_name_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','title_name')">
						{{form['title_name']}}
				  					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','name_of_instructor') || $check_field('add','name_of_instructor') || $check_field('set','name_of_instructor')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="讲师姓名" prop="name_of_instructor">
															<el-input id="name_of_instructor" v-model="form['name_of_instructor']" placeholder="请输入讲师姓名"
							  v-if="(form['master_lecture_hall_id'] && $check_field('set','name_of_instructor')) || (!form['master_lecture_hall_id'] && $check_field('add','name_of_instructor'))" :disabled="disabledObj['name_of_instructor_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','name_of_instructor')">
						{{form['name_of_instructor']}}
				  					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','cover_image') || $check_field('add','cover_image') || $check_field('set','cover_image')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="封面图片" prop="cover_image">
											<el-upload :disabled="disabledObj['cover_image_isDisabled']" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_cover_image"
						:show-file-list="false" v-if="(form['master_lecture_hall_id'] && $check_field('set','cover_image')) || (!form['master_lecture_hall_id'] && $check_field('add','cover_image'))">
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
																<el-col v-if="$check_field('get','vuser_ideo_content') || $check_field('add','vuser_ideo_content') || $check_field('set','vuser_ideo_content')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="视频内容" prop="vuser_ideo_content">
															<el-upload v-if="(form['master_lecture_hall_id'] && $check_field('set','vuser_ideo_content')) || (!form['master_lecture_hall_id'] && $check_field('add','vuser_ideo_content'))" class="upload-demo":file-list="vuser_ideo_content_FileList" :on-preview="openPreview" :on-remove="vuser_ideo_contentRemove" drag
						action="" style="max-width: 300px;width: 100%;" :http-request="upload_vuser_ideo_content" :limit="1" accept="video/ogg,video/mp4,video/webm">
						<i class="el-icon-upload"></i>
						<div class="el-upload__text">将视频拖到此处，或<em>点击上传</em></div>
					</el-upload>
					<div v-else-if="$check_field('get','vuser_ideo_content')">
						<el-button type="primary" @click="$download($fullUrl(form['vuser_ideo_content']),form['vuser_ideo_content'])">下载<i
								class="el-icon-download el-icon--right"></i></el-button>
					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','release_date') || $check_field('add','release_date') || $check_field('set','release_date')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="发布日期" prop="release_date">
											<el-date-picker :disabled="disabledObj['release_date_isDisabled']" v-if="(form['master_lecture_hall_id'] && $check_field('set','release_date')) || (!form['master_lecture_hall_id'] && $check_field('add','release_date'))" id="release_date"
						v-model="form['release_date']" type="date" placeholder="选择日期" value-format="yyyy-MM-dd">
					</el-date-picker>
					<div v-else-if="$check_field('get','release_date')">{{form['release_date']}}</div>
										</el-form-item>
			</el-col>
													<el-col v-if="$check_field('get','introduction_of_lecture_hall') || $check_field('add','introduction_of_lecture_hall') || $check_field('set','introduction_of_lecture_hall')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
							<el-form-item label="讲堂简介" prop="introduction_of_lecture_hall">
								<!-- <quill-editor v-model.number="form['introduction_of_lecture_hall']"
						v-if="(form['master_lecture_hall_id'] && $check_field('set','introduction_of_lecture_hall')) || (!form['master_lecture_hall_id'] && $check_field('add','introduction_of_lecture_hall')) ">
					</quill-editor> -->
					<ai_editor
						v-if="(form['master_lecture_hall_id'] && $check_field('set','introduction_of_lecture_hall')) || (!form['master_lecture_hall_id'] && $check_field('add','introduction_of_lecture_hall'))"
						class="editor el_form_editor_warp"
						:details="form.introduction_of_lecture_hall"
						:form="form"
						@blur_comment="blur_comment_introduction_of_lecture_hall"
						@update_comment="update_comment_introduction_of_lecture_hall"
						:publish_flag="false" />
					<div v-else-if="$check_field('get','introduction_of_lecture_hall')" v-html="form['introduction_of_lecture_hall']"></div>
				</el-form-item>
			</el-col>
						
	
	
	
		
		
	
	
	
		
		
		
		</el-row>
						<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/master_lecture_hall/view','set') || $check_action('/master_lecture_hall/view','add')">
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
				field: "master_lecture_hall_id",
				url_add: "~/api/master_lecture_hall/add?",
				url_set: "~/api/master_lecture_hall/set?",
				url_get_obj: "~/api/master_lecture_hall/get_obj?",
				url_get_list: "~/api/master_lecture_hall/get_list?",
				url_upload: "~/api/master_lecture_hall/upload?",

				query: {
					"master_lecture_hall_id": 0,
				},

				form: {
								"title_name":  '', // 标题名称
										"name_of_instructor":  '', // 讲师姓名
										"cover_image":  '', // 封面图片
										"vuser_ideo_content":  '', // 视频内容
										"release_date":  '', // 发布日期
										"introduction_of_lecture_hall":  '', // 讲堂简介
												"master_lecture_hall_id": 0, // ID
																		"create_by": this.$store.state.user.user_id,
				},
				disabledObj:{
								"title_name_isDisabled": false,
										"name_of_instructor_isDisabled": false,
										"cover_image_isDisabled": false,
										"vuser_ideo_content_isDisabled": false,
										"release_date_isDisabled": false,
										"introduction_of_lecture_hall_isDisabled": false,
										},

																								vuser_ideo_content_FileList: [],
																	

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
			 * 上传视频内容
			 * @param {Object} param 视频参数
			 */
			upload_vuser_ideo_content(param){
									this.uploadFile(param.file, "vuser_ideo_content");
								},
					vuser_ideo_contentRemove() {
			  this.vuser_ideo_content_FileList = []
							  this.form.vuser_ideo_content = ""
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
					        if (this.form["release_date"] && JSON.stringify(this.form["release_date"]).indexOf("-")===-1){
          this.form["release_date"] = this.$toTime(parseInt(this.form["release_date"]),"yyyy-MM-dd")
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
																																if (this.form["vuser_ideo_content"]) {
					this.vuser_ideo_content_FileList = []
					this.vuser_ideo_content_FileList = [
					  {
						url: this.$fullUrl(this.form['vuser_ideo_content']),
						name: this.form['vuser_ideo_content'],
					  },
					];
				}
											if(this.form["release_date"]=="0000-00-00"){
				  this.form["release_date"] = null;
				}
				if(parseInt(this.form["release_date"]) > 9999){
					this.form["release_date"] = this.$toTime(parseInt(this.form["release_date"]),"yyyy-MM-dd")
				}
															
			},

																																																						async submit(param, func){
								if (!param) {
					param = this.form;
				}
				if(!this.form.master_lecture_hall_id){
					param.create_by = this.$store.state.user.user_id;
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
						if(!this.form.master_lecture_hall_id){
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
					
																																																											if (!param.release_date){
					return "发布日期不能为空";
				}
																																				return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/master_lecture_hall/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/master_lecture_hall/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/master_lecture_hall/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/master_lecture_hall/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/master_lecture_hall/view','get');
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
			handlePictureCardPreview(file) {
				this.previewImageUrl = file.url;
				this.previewVisible = true;
			},
			uploadExceed() {
				this.$message({
					message: "最多可设置5张主图",
					type: "warning",
				});
			},
																															blur_comment_introduction_of_lecture_hall(data) {
				this.form['introduction_of_lecture_hall'] = data;
			},
			update_comment_introduction_of_lecture_hall(data) {
				this.form['introduction_of_lecture_hall'] = data;
			},
							},
		created() {
																										},
	}
</script>

<style scoped>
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
	.mul-upload-container{
		display: flex;
	}
	.mul-upload-container .el-form-item__content{
		margin-left: 0 !important;
	}
	.upload-container.hide-upload .el-upload--picture-card {
		display: none;
	}
	.el-upload--picture-card{
		width: 180px;
    	height: 180px;
		line-height: 180px;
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
