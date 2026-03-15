<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
												<el-col v-if="$check_field('get','activity_name') || $check_field('add','activity_name') || $check_field('set','activity_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动名称" prop="activity_name">
															<el-input id="activity_name" v-model="form['activity_name']" placeholder="请输入活动名称"
							  v-if="(form['inheritance_activities_id'] && $check_field('set','activity_name')) || (!form['inheritance_activities_id'] && $check_field('add','activity_name'))" :disabled="disabledObj['activity_name_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','activity_name')">
						{{form['activity_name']}}
				  					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','activity_type') || $check_field('add','activity_type') || $check_field('set','activity_type')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动类型" prop="activity_type">
															<el-input id="activity_type" v-model="form['activity_type']" placeholder="请输入活动类型"
							  v-if="(form['inheritance_activities_id'] && $check_field('set','activity_type')) || (!form['inheritance_activities_id'] && $check_field('add','activity_type'))" :disabled="disabledObj['activity_type_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','activity_type')">
						{{form['activity_type']}}
				  					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','cover_image') || $check_field('add','cover_image') || $check_field('set','cover_image')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="封面图片" prop="cover_image">
											<el-upload :disabled="disabledObj['cover_image_isDisabled']" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_cover_image"
						:show-file-list="false" v-if="(form['inheritance_activities_id'] && $check_field('set','cover_image')) || (!form['inheritance_activities_id'] && $check_field('add','cover_image'))">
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
																<el-col v-if="$check_field('get','activity_time') || $check_field('add','activity_time') || $check_field('set','activity_time')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动时间" prop="activity_time">
															<el-input id="activity_time" v-model="form['activity_time']" placeholder="请输入活动时间"
							  v-if="(form['inheritance_activities_id'] && $check_field('set','activity_time')) || (!form['inheritance_activities_id'] && $check_field('add','activity_time'))" :disabled="disabledObj['activity_time_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','activity_time')">
						{{form['activity_time']}}
				  					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','activity_location') || $check_field('add','activity_location') || $check_field('set','activity_location')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动地点" prop="activity_location">
															<el-input id="activity_location" v-model="form['activity_location']" placeholder="请输入活动地点"
							  v-if="(form['inheritance_activities_id'] && $check_field('set','activity_location')) || (!form['inheritance_activities_id'] && $check_field('add','activity_location'))" :disabled="disabledObj['activity_location_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','activity_location')">
						{{form['activity_location']}}
				  					</div>
														</el-form-item>
			</el-col>
													<el-col v-if="$check_field('get','activity_introduction') || $check_field('add','activity_introduction') || $check_field('set','activity_introduction')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
							<el-form-item label="活动介绍" prop="activity_introduction">
								<!-- <quill-editor v-model.number="form['activity_introduction']"
						v-if="(form['inheritance_activities_id'] && $check_field('set','activity_introduction')) || (!form['inheritance_activities_id'] && $check_field('add','activity_introduction')) ">
					</quill-editor> -->
					<ai_editor
						v-if="(form['inheritance_activities_id'] && $check_field('set','activity_introduction')) || (!form['inheritance_activities_id'] && $check_field('add','activity_introduction'))"
						class="editor el_form_editor_warp"
						:details="form.activity_introduction"
						:form="form"
						@blur_comment="blur_comment_activity_introduction"
						@update_comment="update_comment_activity_introduction"
						:publish_flag="false" />
					<div v-else-if="$check_field('get','activity_introduction')" v-html="form['activity_introduction']"></div>
				</el-form-item>
			</el-col>
						
	
	
	
		
		
						<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="报名限次">
				<el-input id="limit_times" v-model="form['enrollment_information_limit_times']" placeholder="报名限制次数，0为不限"
						  v-if="$check_option('/inheritance_activities/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/inheritance_activities/view','get')" v-html="form['enrollment_information_limit_times']"></div>
			  </el-form-item>
			</el-col>
			
	
	
		
		
		
		</el-row>
						<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/inheritance_activities/view','set') || $check_action('/inheritance_activities/view','add')">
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
				field: "inheritance_activities_id",
				url_add: "~/api/inheritance_activities/add?",
				url_set: "~/api/inheritance_activities/set?",
				url_get_obj: "~/api/inheritance_activities/get_obj?",
				url_get_list: "~/api/inheritance_activities/get_list?",
				url_upload: "~/api/inheritance_activities/upload?",

				query: {
					"inheritance_activities_id": 0,
				},

				form: {
								"activity_name":  '', // 活动名称
										"activity_type":  '', // 活动类型
										"cover_image":  '', // 封面图片
										"activity_time":  '', // 活动时间
										"activity_location":  '', // 活动地点
										"activity_introduction":  '', // 活动介绍
												"inheritance_activities_id": 0, // ID
													"enrollment_information_limit_times": 0, // 报名限制次数
															"create_by": this.$store.state.user.user_id,
				},
				disabledObj:{
								"activity_name_isDisabled": false,
										"activity_type_isDisabled": false,
										"cover_image_isDisabled": false,
										"activity_time_isDisabled": false,
										"activity_location_isDisabled": false,
										"activity_introduction_isDisabled": false,
										},

																																				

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
																																																
			},

																																																						async submit(param, func){
								if (!param) {
					param = this.form;
				}
				if(!this.form.inheritance_activities_id){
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
						if(!this.form.inheritance_activities_id){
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
					
																																																																																									return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/inheritance_activities/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/inheritance_activities/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/inheritance_activities/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/inheritance_activities/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/inheritance_activities/view','get');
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
																															blur_comment_activity_introduction(data) {
				this.form['activity_introduction'] = data;
			},
			update_comment_activity_introduction(data) {
				this.form['activity_introduction'] = data;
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
