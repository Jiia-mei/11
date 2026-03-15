<template>
	<div class="page_user my_home" id="user_address">
		<div class="warp">
			<div class="container">
				<div class="row justify-content-between">
					<div class="col-12 col-md-3">
						<div class="card_menu">
							<!-- 左侧边栏 -->
							<list_admin_menu_user></list_admin_menu_user>
						</div>
					</div>
					<div class="col-12 col-md-9">
						<div class="card_addres pl-2">
							<div class="warp">
								<div class="container-fluid">
									<el-row>
										<div>欢迎来到个人中心</div>
									</el-row>
									<el-row>

										<el-col :span="24">
											<div class="screen-container">
												<iframe v-if="iframeSrc" ref="dynamicIframe" :src="iframeSrc" frameborder="0" :style="{ width: '100%', border: 'none', height: 'auto' }" @load="adjustIframeHeight"></iframe>
											</div>
										</el-col>
                          <el-col :span="8" v-if="$check_action('/online_learning/table','get') || $check_action('/online_learning/list','get')">
                      <div
                        class="card chart"
                        style="min-height: 400px; height: auto; padding: 20px;">
                        <p style="font-weight: bold; font-size: 18px">
                          在线学习进度
                        </p>
                        <el-carousel class="progress-swiper" :autoplay="false">
                          <el-carousel-item
                            v-for="(item, index) in progressCarousel_online_learning"
                            :key="index">
                            <div
                              class="progress-item"
                              v-for="(item2, index2) in item"
                              :key="index2">
                              <el-image
                                style="width: 80px; height: 80px"
                                :src="$fullUrl(item2.cover)"
                                fit="contain">
																<div slot="error" class="image-slot">
																	暂无数据
																</div>
															</el-image>
                              <div class="progress-item-content">
																																																													<p>课程名称：{{ item2["course_name"] }}</p>
																																																																																												<p>课程类型：{{ item2["course_type"] }}</p>
																																																																																																																																																																																																																																		                                <div class="progress-item-content-progress">
                                  <p>进度：</p>
                                  <el-progress
                                    style="width: 80%"
                                    :text-inside="true"
                                    :stroke-width="16"
                                    :percentage="item2.progress" />
                                </div>
                              </div>
                            </div>
                          </el-carousel-item>
                        </el-carousel>
                      </div>
                    </el-col>
                									</el-row>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import list_admin_menu_user from "@/components/diy/list_admin_menu_user.vue";
	export default {
		data() {
			return {
				iframeSrc: null,
							progressCarousel_online_learning: [],
											};
		},
		mounted() {
			this.initScreenIframe();
		},
		methods: {
			initScreenIframe() {
				this.iframeSrc = null;
				let href = window.location.href;
				if (href.indexOf('/home/dist/index.html') !== -1) {
					href = href.split('/home/dist/index.html')[0]
					href = href + '/home/dist/screen/main.html'
				} else {
					href = window.location.origin + '/screen/main.html'
				}
				setTimeout(() => {
					this.iframeSrc = href + '?user_id=' + this.$store.state.user.user_id + "&user_group=" + this.$store.state.user.user_group
				}, 500);
			},
			adjustIframeHeight() {
				const iframe = this.$refs.dynamicIframe;
				try {
					const contentHeight = iframe.contentDocument.body.scrollHeight;
					iframe.style.height = contentHeight + 'px';
					// 监听内部 DOM 变化（动态内容）
					const observer = new MutationObserver(() => {
						const newHeight = iframe.contentDocument.body.scrollHeight;
						iframe.style.height = newHeight + 'px';
					});

					observer.observe(iframe.contentDocument.body, {
						childList: true, // 监听子元素变化
						subtree: true, // 监听所有后代元素
						attributes: true, // 监听属性变化
					});

					// 在组件销毁时停止监听（避免内存泄漏）
					this.$once('hook:beforeDestroy', () => {
						observer.disconnect();
					});
				} catch (e) {
					console.error("无法访问DOM，可能是跨域限制", e);
				}
			},
			async get_nickname(list,flag){
				if (flag) {
					for (let i=0;i<list.length;i++){
						await this.$get(
								"~/api/user/get_obj?user_id="+list[i],
								null,
								(json) => {
									if (json.result) {
										list[i] = json.result.obj.nickname;
									}
								});
					}
				}else {
					for (let i=0;i<list.length;i++){
						await this.$get(
								"~/api/user/get_obj?user_id="+list[i].name,
								null,
								(json) => {
									if (json.result) {
										list[i].name = json.result.obj.nickname;
									}
								});
					}
				}
			},
      			groupArrayByThree_online_learning(arr) {
				const result = [];
				for (let i = 0; i < arr.length; i += 3) {
					const group = arr.slice(i, i + 3);
					result.push(group);
				}
				return result;
			},
			async getProgress_online_learning() {
				const {
					result: { list: progressList },
				} = await this.$get("~/api/progress/get_list?user_id=" + this.$store.state.user.user_id);
				const {
					result: { list: productsList },
				} = await this.$get("~/api/online_learning/get_list", {
					page: 1,
					size: 9999,
				});
				productsList.forEach((element) => {
					let progress = 0;
					progressList.forEach((item) => {
						if (item.source_id == element[item.source_field]) {
							element.progress = ++progress;
						}
					});
				});

				let productsListShow = productsList
					.filter((item) => {
						return item.progress;
					})
					.map((item) => {
						return {
																									course_name: item["course_name"],
																																						course_type: item["course_type"],
																																						cover: item["cover_image"],
																																																																			progress: Number(
								(
									(item.progress / JSON.parse(item.check_item).length) *
									100
								).toFixed(1)
							),
						};
					});
				this.progressCarousel_online_learning = this.groupArrayByThree_online_learning(productsListShow);
			},
                		},
		created() {
      			this.getProgress_online_learning();
                		},
		components: {
			list_admin_menu_user
		},
	};
</script>

<style scoped>
	.container {
		min-height: 800px;
	}
	.progress-item {
		width: 100%;
		display: flex;
		flex-direction: row;
		align-items: center;
		margin-bottom: 20px;
	}

	.progress-item .progress-item-content {
		width: 65%;
		display: flex;
		flex-direction: column;
		height: 80px;
		margin-left: 10px;
		font-size: 14px;
	}

	.progress-item .progress-item-content > p {
		margin-bottom: 5px;
	}

	.progress-item .progress-item-content .progress-item-content-progress {
		display: flex;
		flex-direction: row;
		align-items: center;
		margin-top: auto;
	}
</style>
