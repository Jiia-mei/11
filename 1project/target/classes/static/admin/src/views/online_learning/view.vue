<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
												<el-col v-if="$check_field('get','course_name') || $check_field('add','course_name') || $check_field('set','course_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="课程名称" prop="course_name">
															<el-input id="course_name" v-model="form['course_name']" placeholder="请输入课程名称"
							  v-if="(form['online_learning_id'] && $check_field('set','course_name')) || (!form['online_learning_id'] && $check_field('add','course_name'))" :disabled="disabledObj['course_name_isDisabled']">
				  					</el-input>
					<div v-else-if="$check_field('get','course_name')">
						{{form['course_name']}}
				  					</div>
														</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','course_type') || $check_field('add','course_type') || $check_field('set','course_type')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="课程类型" prop="course_type">
											<el-cascader id="course_type" v-model="form['course_type']" :options="course_type_tree" :props="course_type_cascader" :show-all-levels="false" clearable 
      					placeholder="请选择课程类型" 
      					v-if="(form['online_learning_id'] && $check_field('set', 'course_type')) || (!form['online_learning_id'] && $check_field('add', 'course_type'))">
   		 			</el-cascader>
					<div v-else-if="$check_field('get','course_type')">{{form['course_type']}}</div>
										</el-form-item>
			</el-col>
																<el-col v-if="$check_field('get','cover_image') || $check_field('add','cover_image') || $check_field('set','cover_image')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="封面图片" prop="cover_image">
											<el-upload :disabled="disabledObj['cover_image_isDisabled']" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_cover_image"
						:show-file-list="false" v-if="(form['online_learning_id'] && $check_field('set','cover_image')) || (!form['online_learning_id'] && $check_field('add','cover_image'))">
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
																<el-col v-if="$check_field('get','release_date') || $check_field('add','release_date') || $check_field('set','release_date')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="发布日期" prop="release_date">
											<el-date-picker :disabled="disabledObj['release_date_isDisabled']" v-if="(form['online_learning_id'] && $check_field('set','release_date')) || (!form['online_learning_id'] && $check_field('add','release_date'))" id="release_date"
						v-model="form['release_date']" type="date" placeholder="选择日期" value-format="yyyy-MM-dd">
					</el-date-picker>
					<div v-else-if="$check_field('get','release_date')">{{form['release_date']}}</div>
										</el-form-item>
			</el-col>
													<el-col v-if="$check_field('get','course_introduction') || $check_field('add','course_introduction') || $check_field('set','course_introduction')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
							<el-form-item label="课程介绍" prop="course_introduction">
								<!-- <quill-editor v-model.number="form['course_introduction']"
						v-if="(form['online_learning_id'] && $check_field('set','course_introduction')) || (!form['online_learning_id'] && $check_field('add','course_introduction')) ">
					</quill-editor> -->
					<ai_editor
						v-if="(form['online_learning_id'] && $check_field('set','course_introduction')) || (!form['online_learning_id'] && $check_field('add','course_introduction'))"
						class="editor el_form_editor_warp"
						:details="form.course_introduction"
						:form="form"
						@blur_comment="blur_comment_course_introduction"
						@update_comment="update_comment_course_introduction"
						:publish_flag="false" />
					<div v-else-if="$check_field('get','course_introduction')" v-html="form['course_introduction']"></div>
				</el-form-item>
			</el-col>
						
	
	
	
		
		
	
	
	
		
		
		
		</el-row>
			<el-col>
			<el-form-item label="进度检查项">
				<div class="check-item-list">
					<div
						class="check-item-li"
						v-for="(item, index) in checkList"
						:key="index"
					>
						<div
							class="check-item"
							:class="{ 'check-item-complete': item.progress === 1 }"
							v-if="!item.showEdit"
						>
							<el-image
								class="image-container"
								fit="contain"
								:src="$fullUrl(item.cover)"
							>
								<template slot="error">
									<div class="image-slot">
										<i class="el-icon-picture"></i>
									</div>
								</template>
							</el-image>
							<div class="check-item-title">
								<p v-if="item.title">{{ item.title }}</p>
								<p v-else class="ccc">请输入标题</p>
								<!-- <div v-html="item.desc"></div> -->
							</div>
							<div class="check-item-btn" v-if="item.progress === 0">
								<div v-if="item.title">
									<el-popconfirm
										class="box-item"
										title="确定完成此条检查项吗？"
										placement="top-start"
										@confirm="confirmCheckItem(index)"
									>
										<template slot="reference">
											<el-button type="success" icon="el-icon-check" circle />
										</template>
									</el-popconfirm>
								</div>

								<el-button
									v-if="$check_action('/online_learning/view', 'set')"
									type="primary"
									icon="el-icon-edit"
									circle
									@click="editCheckItem(index)"
								/>
								<el-popconfirm
									v-if="$check_action('/online_learning/view', 'del')"
									class="box-item"
									title="确定删除此条检查项吗？"
									placement="top-start"
									@confirm="deleteCheckItem(index)"
								>
									<template slot="reference">
										<el-button type="danger" icon="el-icon-delete" circle />
									</template>
								</el-popconfirm>
							</div>
						</div>
						<div
							class="check-item"
							:class="{ 'check-item-complete': item.progress === 1 }"
							v-else
						>
							<div class="check-item-title">
								<p v-if="item.title">{{ item.title }}</p>
								<p v-else class="ccc">请输入标题</p>
							</div>
							<div class="check-item-btn" v-if="item.progress === 0">
								<el-popconfirm
									class="box-item"
									title="确定完成此条检查项吗？"
									placement="top-start"
									@confirm="confirmCheckItem(index)"
								>
									<template slot="reference">
										<el-button
											type="success"
											icon="el-icon-check"
											circle
											v-if="item.title"
										/>
									</template>
								</el-popconfirm>
								<el-button
									type="primary"
									icon="el-icon-edit"
									circle
									@click="item.showEdit = !item.showEdit"
								/>
								<el-popconfirm
									class="box-item"
									title="确定删除此条检查项吗？"
									placement="top-start"
									@confirm="deleteCheckItem(index)"
								>
									<template slot="reference">
										<el-button type="danger" icon="el-icon-delete" circle />
									</template>
								</el-popconfirm>
							</div>
						</div>
						<div class="check-item-form" v-if="item.showEdit">
							<el-form
								:model="checkForm"
								label-width="auto"
								class="edit_customized_products_form"
								size="large"
							>
								<el-row class="row_e">
									<el-col
										:xs="24"
										:sm="24"
										:lg="24"
										class="el_form_item_warp"
									>
										<el-form-item label="标题">
											<el-input
												v-model="checkForm.title"
												placeholder="请输入标题 "
											></el-input>
										</el-form-item>
										<el-form-item label="封面">
											<el-upload
												class="avatar-uploader"
												drag
												accept="image/gif, image/jpeg, image/png, image/jpg"
												action=""
												:http-request="check_upload_cover"
												:show-file-list="false"
											>
												<img
													id="cover"
													v-if="checkForm.cover"
													:src="$fullUrl(checkForm.cover)"
													class="avatar"
												/>
												<i class="el-icon-plus" v-else></i>
											</el-upload>
										</el-form-item>
										<el-form-item
											label="资源文件"
											prop="customized_declaration"
										>
											<div>
												<el-upload
													:file-list="checkForm.file"
													class="upload-file"
													drag
													style="width: 100%"
													:http-request="check_upload_file"
													:multiple="false"
													:limit="1"
													:on-exceed="fileExceed"
													:on-preview="openProgressFile"
													action=""
												>
													<i class="el-icon-plus"></i>
													<div class="el-upload__text">
														将文件拖到此处，或<em>点击上传</em>
													</div>
												</el-upload>
											</div>
										</el-form-item>
										<el-form-item label="描述">
											<quill-editor v-model.number="checkForm.desc">
											</quill-editor>
										</el-form-item>
									</el-col>
								</el-row>
								<div class="footer">
									<el-button
										type="primary"
										size="large"
										@click="checkSave(index)"
										>保存</el-button
									>
									<el-button size="large" @click="item.showEdit = false"
										>取消</el-button
									>
								</div>
							</el-form>
						</div>
					</div>
					<el-button type="primary" icon="el-icon-plus" @click="addCheckItem"
						>新增一条</el-button
					>
				</div>
			</el-form-item></el-col
		>
						<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/online_learning/view','set') || $check_action('/online_learning/view','add')">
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
				field: "online_learning_id",
				url_add: "~/api/online_learning/add?",
				url_set: "~/api/online_learning/set?",
				url_get_obj: "~/api/online_learning/get_obj?",
				url_get_list: "~/api/online_learning/get_list?",
				url_upload: "~/api/online_learning/upload?",

				query: {
					"online_learning_id": 0,
				},

				form: {
								"course_name":  '', // 课程名称
										"course_type":  '', // 课程类型
										"cover_image":  '', // 封面图片
										"release_date":  '', // 发布日期
										"course_introduction":  '', // 课程介绍
												"online_learning_id": 0, // ID
																	check_item: null,
							"create_by": this.$store.state.user.user_id,
				},
				disabledObj:{
								"course_name_isDisabled": false,
										"course_type_isDisabled": false,
										"cover_image_isDisabled": false,
										"release_date_isDisabled": false,
										"course_introduction_isDisabled": false,
										},

															course_type_cascader: {
					value: 'course_type',
					label: 'course_type',
					children: 'children',
					emitPath: false,
					expandTrigger: 'hover',
				},
				// 商品分类树形数据
				course_type_tree: [],
						// 课程类型选项列表
				list_course_type: [""],
																								

							checkItemDefault: {
			title: null,
			cover: null,
			file: [],
			desc: "",
			progress: 0,
			showEdit: false,
		},
		checkList: [],
		checkForm: {
			title: null,
			cover: null,
			file: [],
			desc: "",
			progress: 0,
			showEdit: false,
		},
		confirmList: [],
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
			 * 获取课程类型列表
			 */
			
						async get_list_course_type() {
			 	let param = {}
			  			  				  			  				  			  				  			  				  			  				  			  				  			  				  			  				  			  				  			  				  				var json = await this.$get("~/api/course_type/get_list?",param);
				if(json.result && json.result.list){
			  					const hasFatherId = json.result.list.some(item => 'father_id' in item);
					if (hasFatherId) {
						this.course_type_tree = this.build_course_type_tree(json.result.list, 0);
					} else {
						this.course_type_tree = json.result.list;
					}
					if (!this.query.online_learning_id && this.course_type_tree.length > 0) {
										this.form["course_type"] = this.course_type_tree[0]["course_type"];
									}
			  				}
				else if(json.error){
					console.error(json.error);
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
																														if(this.form["release_date"]=="0000-00-00"){
				  this.form["release_date"] = null;
				}
				if(parseInt(this.form["release_date"]) > 9999){
					this.form["release_date"] = this.$toTime(parseInt(this.form["release_date"]),"yyyy-MM-dd")
				}
															
				if(this.form.check_item) {
					this.$get("~/api/progress/get_list?user_id=" + this.user.user_id + "&source_id=" + this.query.online_learning_id).then((res) => {
						let checkList = JSON.parse(this.form.check_item)
						res.result.list.forEach((item) => {
							checkList.forEach((item2) => {
								if(item2.title == item.title){
									item2.progress = 1;
									item2.showEdit = false;
								}
							})
						})
						this.checkList = checkList;
					})
				}
			},

																																															async submit(param, func){
								if (!param) {
					param = this.form;
				}
				if(!this.form.online_learning_id){
					param.create_by = this.$store.state.user.user_id;
				}
																				var pm = this.events("submit_before", Object.assign({}, param)) || param;
				var msg = await this.events("submit_check", pm);
				var ret;

							this.confirmList.forEach((item) => {
					let data = {
						user_id: this.user.user_id,
						title: this.checkList[item].title,
						source_table: "online_learning",
						source_field: "online_learning_id",
						source_id: this.form.online_learning_id,
					};
					this.$post("~/api/progress/add", data);
				});

				let checkList = this.checkList.filter((item) => {
					item.progress = 0;
      		item.showEdit = false;
					return item.title;
				});
				checkList.length && (pm.check_item = JSON.stringify(checkList));
			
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
						if(!this.form.online_learning_id){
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
					bl = this.$check_action('/online_learning/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/online_learning/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/online_learning/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/online_learning/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/online_learning/view','get');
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
																										blur_comment_course_introduction(data) {
				this.form['course_introduction'] = data;
			},
			update_comment_course_introduction(data) {
				this.form['course_introduction'] = data;
			},
								addCheckItem() {
				this.checkList.forEach((item) => {
					item.showEdit = false;
				});
				this.checkForm = JSON.parse(JSON.stringify(this.checkItemDefault));
				this.checkList.push(JSON.parse(JSON.stringify(this.checkItemDefault)));
			},
			confirmCheckItem(index) {
				this.checkList[index].progress = 1;
				this.checkList[index].showEdit = false;
				this.confirmList.push(index);
			},
			editCheckItem(index) {
				this.checkList.forEach((item) => {
					item.showEdit = false;
				});
				this.checkList[index].showEdit = true;
				this.checkForm = JSON.parse(JSON.stringify(this.checkList[index]));
			},
			deleteCheckItem(index) {
				this.checkList.splice(index, 1);
			},
			fileExceed() {
				this.$toast("最多只能上传一个文件", "warning");
			},
			openProgressFile(file) {
				let fileUrl = this.$fullUrl(file.url)
				window.open(fileUrl);
			},
			check_upload_cover({ file }) {
				const that = this;
				var formobj = new FormData();
				formobj.append("file", file);
				this.$upload(this.url_upload, formobj, function(json) {
					if (json) {
						that.checkForm.cover = json.result.url;
					} else {
						that.$toast("上传失败！", "danger");
					}
				});
			},
			check_upload_file({ file }) {
				var _this = this;
				var form = new FormData(); // FormData 对象
				form.append("file", file); // 文件对象
				this.$upload(this.url_upload, form, function(json) {
					if (json.result) {
						_this.checkForm.file = [{
							name: json.result.url.split("/upload/")[1],
							url: json.result.url,
						}];
					} else {
						_this.$toast("上传失败！");
					}
				});
			},
			async checkSave(index) {
				if (!this.checkForm.title) {
					this.$toast("请输入标题");
					return;
				}
				let file = [];
				if (this.checkForm.file[0]) {
					file = [
						{
							name: this.checkForm.file[0].name,
							url: `/upload/${this.checkForm.file[0].name}`,
						},
					];
				}
				this.$set(this.checkList, index, {
					...this.checkForm,
					...{
						file,
						progress: 0,
						showEdit: false,
					},
				});
			},
		},
		created() {
								this.get_list_course_type();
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
