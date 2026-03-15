<template>
	<el-main class="bg edit_wrap exam">
		<el-form ref="form" :model="form" status-icon label-width="70px">
			<el-row class="row_e">

				<el-col :xs="24" :sm="24" :lg="24" class="el_form_item_warp">
					<el-form-item label="名称" prop="name">
						<el-input v-model="form.name"></el-input>
					</el-form-item>
				</el-col>

				<el-col :xs="24" :sm="24" :lg="24" class="el_form_item_warp">
					<el-form-item label="答题时长" prop="duration">
						<el-input-number v-model="form.duration"></el-input-number>
					</el-form-item>
				</el-col>

				<!-- // 考试优化开始 -->
				<el-col :xs="24" :sm="24" :lg="24" class="el_form_item_warp">
					<el-form-item label="开放时间">
						<el-date-picker
							v-model="open_time"
							type="datetimerange"
							range-separator="至"
							start-placeholder="开始日期"
							end-placeholder="结束日期"
							value-format="yyyy-MM-dd HH:mm:ss"
							@change="openTimeChange">
						</el-date-picker>
					</el-form-item>
				</el-col>
				<!-- // 考试优化结束 -->

				<!-- // 考试优化开始 -->
				<el-col :xs="24" :sm="24" :lg="24" class="el_form_item_warp">
					<el-form-item label="多次答题" prop="status">
						<el-select v-model="form.reuse_state" placeholder="请选择">
							<el-option label="启用" value="启用">
								启用
							</el-option>
							<el-option label="禁用" value="禁用">
								禁用
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<!-- // 考试优化结束 -->

				<!-- <el-col :xs="24" :sm="24" :lg="24" class="el_form_item_warp">
					<el-form-item label="总分" prop="score">
						<el-input-number v-model="form.score"></el-input-number>
					</el-form-item>
				</el-col> -->

				<el-col :xs="24" :sm="24" :lg="24" class="el_form_item_warp">
					<el-form-item label="状态" prop="status">
						<el-select v-model="form.status" placeholder="请选择">
							<el-option label="启用" value="启用">
								启用
							</el-option>
							<el-option label="禁用" value="禁用">
								禁用
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>

				
			</el-row>
			<el-col :xs="24" :sm="24" :lg="24" class="el_form_btn_warp">
					<el-form-item>
						<el-col :xs="24" :sm="24" :lg="12" class="el_form_btn el_form_btn_1">
							<el-button style="width: 100%; float: left;" type="primary" @click="submit()">提交
							</el-button>
						</el-col>
						<el-col :xs="24" :sm="24" :lg="12" class="el_form_btn el_form_btn_2">
							<el-button style="width: 100%; float: right;" @click="cancel()">取消</el-button>
						</el-col>
					</el-form-item>
				</el-col>
		</el-form>
	</el-main>
</template>

<script>
	import mixin from "@/mixins/page.js";

	export default {
		mixins: [mixin],
		data() {
			return {
				field: "exam_id",
				url_add: "~/api/exam/add?",
				url_set: "~/api/exam/set?",
				url_get_obj: "~/api/exam/get_obj?",
				url_upload: "~/api/exam/upload?",

				query: {
					exam_id: 0,
				},

				form: {
					exam_id: 0,
					name: "",
					duration: 60,
					score: 0,
					status: "启用",
					// 考试优化开始
					open_start: null,
					open_end: null,
					reuse_state: "启用",
					// 考试优化结束
				},
				// 考试优化开始
				open_time: [],
				// 考试优化结束

			}
		},
		methods: {
			// 考试优化开始
			openTimeChange() {
				if (this.open_time.length == 0) {
					this.form.open_start = null;
					this.form.open_end = null;
				} else {
					this.form.open_start = this.open_time[0];
					this.form.open_end = this.open_time[1];
				}
			},
		},
		watch: {
			form: {
				handler: function(val) {
					if (val.open_start && val.open_end) {
						// 使用整个数组赋值的方式
						this.open_time = [val.open_start, val.open_end];
					}
				},
				deep: true
			}
		},
		// 考试优化结束
		created() {}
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

	.el-row {
		justify-content: start;
		justify-items: start;
		align-items: start;
		align-content: flex-start;
	}
</style>
