<template>
	<div class="diy_details page_online_learning" id="online_learning_details">

		<div class='warp_dt_box'>
		<div class='warp'>
			<div class='container'>
				<div class='row'>
					<div class='col'>
						<div class='card_online_learning'>
							<div_online_learning :obj="obj"></div_online_learning>

						</div>
					</div>
				</div>
			</div>
		</div>
		      <div class="warp">
        <div class="container chek-box">
          <div class="check-progress">
            <p style="margin: 0;">完成进度</p>
            <el-progress
              style="width: 50%"
              :text-inside="true"
              :stroke-width="18"
              :percentage="percentage"
              color="#FF563D" />
          </div>
          <div class="check-item-list">
            <div
              class="check-item-li"
              v-for="(item, index) in checkList"
              :key="index">
              <div
                class="check-item"
                :class="{ 'check-item-complete': item.progress === 1 }"
                @click="showCheckDetail(item, index)"
                v-if="!item.showEdit">
                <el-image
                  v-if="item.cover"
                  class="image-container"
                  fit="contain"
                  :src="$fullUrl(item.cover)">
                </el-image>
                <div class="check-item-title">
                  <p>{{ item.title }}</p>
                  <!-- <div v-if="item.desc" v-html="item.desc"></div> -->
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
		
		<!-- 评论区 -->
		<div class="warp" v-if="$check_action('/comment/list', 'get')">
			<div class="container">
				<div class="row review">
					<!-- 评论区 -->
					<div class="col">
						<bar_title class="mt" title="评论区"	v-if="list_comment.length"/>
						<div class="comment_box"	v-if="list_comment.length">
							<list_comment
									class="w-100"
									:list="list_comment"
									:obj="form_comment" 
									@reset="update_comment()"
									@update-comment="update_comment"
									:self="isSelf"
							/>
							<b-pagination-nav
									:base-url="$route.path"
									:number-of-pages="count_pages"
									:link-gen="link_gen"
									@change="change_page"
									first-number
									last-number
							/>
						</div>

						<!-- 发表评论 -->
						<div class="form_editor form_edit_box">
							<div class="details_form_editor_title">发表评论</div>
							<div class="fl ml-3 answer_title" v-show="form_comment.reply_to_id">
								对 <i>{{ respondent }}</i> 回复:
							</div>
							<div class="fr mr-3" v-show="form_comment.reply_to_id">
								<b-button
										variant="outline-primary reset_answer_personnel"
										size="sm"
										@click="form_comment.reply_to_id = 0"
								>重置回复人
								</b-button
								>
							</div>
							<form_editor
									class="fn"
									:form="form_comment"
									@update_comment="update_comment"
							/>
						</div>
					</div>
				</div>
			</div>
		</div>
</div>
    <el-dialog title="进度" :visible.sync="checkDialogVisible" width="80%">
      <div class="check-box" v-if="checkDetail">
        <p class="check-box-title">{{ checkDetail.title }}</p>
        <div class="check-box-desc" v-html="checkDetail.desc"></div>
        <el-image
          v-if="checkDetail.fileType == 'image' && checkDetail.file[0]"
          style="width: 200px; height: 200px"
          :src="$fullUrl(checkDetail.file[0].url)"
          fit="contain" />
        <video
          v-if="checkDetail.fileType == 'video' && checkDetail.file[0]"
          style="width: 200px; height: 200px"
          :src="$fullUrl(checkDetail.file[0].url)"
          controls
          fit="contain"></video>
        <a
          v-if="checkDetail.file[0]"
          :href="$fullUrl(checkDetail.file[0].url)"
          target="_blank"
          >{{ checkDetail.file[0].name }}</a
        >
      </div>
      <span slot="footer" class="dialog-footer">
        <el-button
          type="primary"
          v-if="checkDetail && !checkDetail.progress"
          @click="confirmCheckItem">
          完成
        </el-button>
      </span>
    </el-dialog>
	</div>
</template>

<script>
	import div_online_learning from "@/components/diy/div_online_learning.vue";
	import list_comment from "@/components/diy/list_comment.vue";
	import bar_title from "@/components/diy/bar_title.vue";
	import form_editor from "@/components/diy/form_editor.vue";
	import mixin from "@/mixins/page.js";
	export default {
		mixins:[mixin],
		components:{
			list_comment,
			bar_title,
			form_editor,
			div_online_learning
		},
		data(){
			return{
				url_get_obj: "~/api/online_learning/get_obj?",

				field: "online_learning_id",

				obj: {
					"praise_len": 0,
				},

				query: {
						"course_name": "",
							"course_type": "",
							"cover_image": "",
							"release_date": "",
							"course_introduction": "",
						"online_learning_id":0,
				},
				// 点赞
				praise: 0,
				// 点赞状态
				state_praise: false,
				// 收藏状态
				state_collect: false,
				list_comment: [],
				form_comment: {
					source_table: "online_learning",
					source_field: "online_learning_id",
					source_id: 0,
					reply_to_id: 0,
				},
				count_pages: 1, // 页面数
				checkList: [],
				percentage: 0,
				checkDialogVisible: false,
				checkDetail: null,
				checkDetailIndex: null,
			}
		},
		methods:{
			async get_obj_after(json) {
				// 判断是否获取到数据
				if (json && json.result && json.result.obj) {
					console.log(json.result.obj)
													if(json.result.obj["release_date"]=="0000-00-00"){
					  json.result.obj["release_date"] = null;
					}
					if(parseInt(json.result.obj["release_date"]) > 9999){
						json.result.obj["release_date"] = this.$toTime(parseInt(json.result.obj["release_date"]),"yyyy-MM-dd")
					}
								var obj = json.result.obj;
					this.obj = obj
					// 获取点赞数
					this.get_praise(obj);
					// 初始化收藏状态
					this.get_collect(obj);
					this.get_comment(obj);
					this.form_comment.source_id = this.obj.online_learning_id;
										if (obj.check_item) {
						this.$get("~/api/progress/get_list?user_id=" + this.$store.state.user.user_id + "&source_id=" + this.obj.online_learning_id + "&source_table=online_learning").then((res) => {
							let checkList = JSON.parse(obj.check_item);
							res.result.list.forEach((item) => {
								checkList.forEach((item2) => {
									if(item2.title == item.title){
										item2.progress = 1;
									}
								})
							})
							this.checkList = checkList;

							let completedNum = res.result.count
							this.percentage = Number(
								((completedNum / this.checkList.length) * 100).toFixed(1)
							);
						})
					}
				}
			},
								/**
			 * 初始化收藏状态
			 * @param {Object} obj
			 */
			get_collect(obj) {
				var user_id = this.user.user_id;

				var query = {
					source_table: "online_learning",
					source_field: "online_learning_id",
					source_id: obj["online_learning_id"],
					user_id
				};

				this.$get('~/api/collect/count?', query, (res) => {
					console.log(res);
					if (res.result || res.result === 0) {
						var bl = res.result ? true : false;
						this.state_collect = bl;
						console.log("收藏状态：" + bl);
					}
					else if(res.error) {
						console.error(res.error);
					}
				});
			},
		 /****
			 * 分享点击
			 *
			 *  */
			toShare(e){
				window.open(e);
			},
			/**
			 * 改变收藏状态
			 */
			change_collect() {
				var user_id = this.user.user_id;

				var query = {
					source_table: "online_learning",
					source_field: "online_learning_id",
					source_id: this.obj["online_learning_id"],
					user_id
				};

				// 收藏状态
				if (this.state_collect) {
					this.state_collect = false;
					this.$get('~/api/collect/del?', query, (res) => {
						if(res.result){
							var collect = _this.obj.collect-1
							this.$post('~/api/online_learning/set?online_learning_id=' + _this.obj["online_learning_id"], {
								collect
							}, (res) => {
								if(res.result){
									console.log("添加收藏数状态：" ,res.result);
								}
								else if(res.error){
									console.error(res.error);
								}
							});
							this.$toast("取消收藏");
						}
						else if (res.error){
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				} else {
					this.state_collect = true;
								query.title = this.obj.course_name
																			query.img = this.obj.cover_image
																		this.$post('~/api/collect/add?', query, (res) => {
						if (res.result) {
							var collect = _this.obj.collect+1
							this.$post('~/api/online_learning/set?online_learning_id=' + _this.obj["online_learning_id"], {
								collect
							}, (res) => {
								if(res.result){
									console.log("添加收藏数状态：" ,res.result);
								}
								else if(res.error){
									console.error(res.error);
								}
							});
							this.$toast("收藏成功");
						}
						else if (res.error) {
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				};
			},
			/**
			 * 获取点赞
			 * @param {Object} obj
			 */
			get_praise(obj) {
				var user_id = this.user.user_id;

				this.$get("~/api/praise/count?", {
					source_table: "online_learning",
					source_field: "online_learning_id",
					source_id: obj["online_learning_id"]
				}, (res) => {
					if (res.result || res.result === 0) {
						this.praise = res.result;
						console.log("点赞数：" ,res.result);
					}
					else if (res.error){
						this.$toast(res.error.message);
						console.error(res.error);
					}
				});

				this.$get("~/api/praise/count?", {
					source_table: "online_learning",
					source_field: "online_learning_id",
					source_id: obj["online_learning_id"],
					user_id
				}, (res) => {
					if (res.result || res.result === 0) {
						this.state_praise = res.result ? true : false;
						console.log("点赞状态：" ,res.result);
					}
					else if (res.error){
						this.$toast(res.error.message);
						console.error(res.error);
					}
				})
			},

			/**
			 * 改变点赞数
			 */
			change_praise(obj) {
				var user_id = this.user.user_id;

				var query = {
					source_table: "online_learning",
					source_field: "online_learning_id",
					source_id: this.obj["online_learning_id"],
					user_id
				};

				var _this = this;
        _this.obj.praise_len = parseInt(_this.obj.praise_len)
				// 点赞状态
				if (this.state_praise) {
					this.state_praise = false;
					this.$get('~/api/praise/del?', query, (res) => {
						if(res.result){
							var praise_len = _this.obj.praise_len-1
							this.$post('~/api/online_learning/set?online_learning_id=' + _this.obj["online_learning_id"], {
								praise_len
							}, (res) => {
								if(res.result){
									console.log("添加点赞数状态：" ,res.result);
								}
								else if(res.error){
									console.error(res.error);
								}
							});
							this.$toast("取消点赞");
						}
						else if (res.error){
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				} else {
					this.state_praise = true;
					this.$post('~/api/praise/add?', query, (res) => {
						if (res.result) {
							var praise_len = _this.obj.praise_len+1
							this.$post('~/api/online_learning/set?online_learning_id=' + _this.obj["online_learning_id"], {
								praise_len
							}, (res) => {
								if(res.result){
									console.log("添加点赞数状态：" ,res.result);
								}
								else if(res.error){
									console.error(res.error);
								}
							});
							this.$toast("点赞成功");
						}
						else if (res.error) {
							this.$toast(res.error.message);
							console.error(res.error);
						}
					});
				};
			},
			/**
			 * 分页器
			 * @param { Number } page_num 分页数
			 * @return { Object } 查询对象
			 */
			link_gen(page_num) {
				return {
					query: this.query,
				};
			},
			/**
			 *加载下一页
			 */
			change_page(page_num) {
				this.get_comment(this.obj, page_num);
				this.form_comment.reply_to_id = 0;
			},
			/**
			 * 更新评论
			 */
			update_comment() {
				this.get_comment(this.obj);
			},
			/**
			 * 获取评论
			 * @param { Object } obj 文章对象
			 * @param { Number } page 分页数
			 * @param { Number } size 评论显示条数
			 */
			get_comment(obj, page = 1, size = 5) {
				this.$get(
						"~/api/comment/get_list?",
						{
							source_table: "online_learning",
							source_field: "online_learning_id",
							source_id: this.obj["online_learning_id"],
							page,
							size,
							reply_to_id: "0",
							orderby: "create_time desc",
						},
						(json) => {
							if (json.result) {
								var list_comment = json.result.list;
								list_comment.map((o) => {
									o.list_reply = [];
								});
								this.add_reply(list_comment).then((list) => {
									this.list_comment = list;
								});
								this.count_pages = Math.ceil(json.result.count / size) || 1
							}
						}
				);
			},
			/**
			 * @param { Array } list 评论列表
			 * 添加回复到评论列表
			 */
			add_reply(list) {
				return new Promise((resolve) => {
					for (let idx = 0; idx < list.length; idx++) {
						const obj = list[idx];
						this.$get(
								"~/api/comment/get_list?",
								{
									source_table: "online_learning",
									source_field: "online_learning_id",
									source_id: this.obj["online_learning_id"],
									orderby: "create_time desc",
									reply_to_id: obj.comment_id,
								},
								(res) => {
									if (res.result) {
										obj.list_reply = res.result.list;
									}
								}
						);
					}
					resolve(list);
				});
			},

    showCheckDetail(data, index) {
      this.checkDetail = data;
      this.checkDetailIndex = index;
      let fileType;

      if (this.checkDetail.file[0]) {
        fileType = this.$getFileType(this.checkDetail.file[0].name);
      }
      this.checkDetail.fileType = fileType;
      this.checkDialogVisible = true;
    },
    confirmCheckItem() {
      this.checkDialogVisible = false;
      let data = {
        user_id: this.user.user_id,
        title: this.checkDetail.title,
        source_table: "online_learning",
        source_field: "online_learning_id",
        source_id: this.obj.online_learning_id,
      };

      this.$post("~/api/progress/add", data).then((res) => {
				if (res.result) {
					window.location.reload();
				} else if (res.error) {
					this.$toast(res.error.message);
				}
      });
    },
		},
		computed: {
			respondent() {
				var reply_to_id = this.form_comment.reply_to_id;
				var respondent = "";
				this.list_comment.map((o) => {
					if (o.comment_id === reply_to_id) {
						respondent = o.nickname;
					}
				});
				return respondent;
			},
			isSelf() {
				return (this.obj.create_by === this.user.user_id) || this.user.user_group == '管理员';
			}
		},

		mounted() {
		},

	}
</script>

<style>
.qecode {
  display: flex;
  align-content: center;
  width: 270px;
  background: white;
  position: absolute;
  left: 20%;
  top: 20px;
  z-index: 999;
}
.qecodeImg {
  display: flex;
  flex-direction: column;
  align-content: center;
  text-align: center;
  padding-top: 10px;
  margin: 0 auto;
}
.btn_share{
	display: inline-block;
	position: relative;
	top: 15px;
	background: rgb(240, 238, 238);
	border: 1px solid #ccc;
	height: 38px;
	margin-left: 10px;
	padding: 3px 10px;
	cursor: pointer;
	overflow: hidden;
	border-radius: 5px;
}
.btn_share_icon{
	width: 30px;
	height: 28px;
	float: left;
	margin-right: 10px;
}
.share_box{
	display: none;
	float: left;
}
.share_box img{
	width: 30px;
	height: 28px;
	margin-right: 10px;
}
.btn_share:hover .share_box{
	display: block;
}

.chek-box {
  margin-top: 20px;
  padding: 1.5rem 0;
  box-sizing: border-box;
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
  background-color: #f0f0f0;
  line-height: 100%;
  position: relative;
  margin: 10px 0;
  cursor: pointer;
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
  text-align: left;
  font-size: 16px;
}
.check-item-list .check-item-li .check-item .check-item-title > div {
  width: 100%;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  margin-top: 10px;
}
.check-item-list .check-item-li .check-item .check-item-btn {
  margin-left: auto;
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
  border: 1px solid #007bff;
  overflow: hidden;
  position: relative;
}
.check-item-list .check-item-li .check-item-complete:before {
  content: "";
  position: absolute;
  right: 0;
  top: 0;
  border: 15px solid #007bff;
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
.check-progress {
  width: 100%;
  display: flex;
  flex-direction: row;
  align-items: center;
}
.check-progress > p {
  margin-right: 10px;
}
.check-box {
  display: flex;
  flex-direction: column;
  padding: 15px;
  box-sizing: border-box;
}
.check-box .check-box-title {
  font-size: 18px;
  font-weight: bold;
  margin-bottom: 15px;
}
.check-box-desc img{
	width: 100%;
}
</style>
