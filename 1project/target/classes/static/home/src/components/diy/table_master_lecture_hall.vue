<template>
  <el-main class="bg table_wrap">
    <el-form label-position="right" :model="query" class="form p_4" label-width="120">
      <el-row class="rows row1">

          
                                                              <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="标题名称">
                                                      <el-input v-model="query.title_name"></el-input>
                                                </el-form-item>
                    </el-col>
                                                                      <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="讲师姓名">
                                                      <el-input v-model="query.name_of_instructor"></el-input>
                                                </el-form-item>
                    </el-col>
                                                                                                                                                                                                        </el-row>
      <el-row class="rows row2">
      	<el-col :xs="24" :sm="24" :lg="24" class="search_btn_wrap search_btns">
         <el-col :xs="24" :sm="10" :lg="8" class="search_btn_1 search_btn_wrap_1 btns">
                              <el-button type="primary" @click="search()" class="search_btn_find">查询</el-button>
                <el-button @click="reset()" style="margin-right: 74px;" class="search_btn_reset">重置</el-button>
                                                                    <el-button v-if="$check_action('/master_lecture_hall/table','add') || $check_action('/master_lecture_hall/view','add')" @click="$router.push('./view?')" class="add">添加</el-button>
            <el-button v-if="$check_action('/master_lecture_hall/table','del') || $check_action('/master_lecture_hall/view','del')" class="search_btn_del" type="danger" @click="delInfo()">删除</el-button>
                        </el-col>
       
        </el-col>
      </el-row>
    </el-form>
	    <el-table :data="list" @selection-change="selectionChange" @sort-change="$sortChange" style="width: 100%" id="dataTable" row-key="master_lecture_hall_id" :tree-props="{ children: 'children', hasChildren: 'hasChildren' }"
			:default-expand-all="isExpandAll" ref="tableRef">
	                <el-table-column fixed type="selection" tooltip-effect="dark" width="55">
            </el-table-column>
                                                  <el-table-column prop="title_name" @sort-change="$sortChange" label="标题名称"                                v-if="$check_field('get','title_name')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['title_name'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="name_of_instructor" @sort-change="$sortChange" label="讲师姓名"                                v-if="$check_field('get','name_of_instructor')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['name_of_instructor'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="cover_image" @sort-change="$sortChange" label="封面图片"                                v-if="$check_field('get','cover_image')" min-width="200">
                                      <template slot-scope="scope">
                      <el-image style="width: 100px; height: 100px" :src="$fullUrl(scope.row['cover_image'])"
                                :preview-src-list="[$fullUrl(scope.row['cover_image'])]">
                        <div slot="error" class="image-slot">
                          <img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
                        </div>
                      </el-image>
                    </template>
				                </el-table-column>
                                              <el-table-column prop="vuser_ideo_content" @sort-change="$sortChange" label="视频内容"                                v-if="$check_field('get','vuser_ideo_content')" min-width="200">
                                      <template slot-scope="scope">
                      <a href="javascript:void(0)" @click="vuser_ideo_contentVideoPlay($fullUrl(scope.row['vuser_ideo_content']))" >点此播放</a>
                    </template>
                                </el-table-column>
                                              <el-table-column prop="release_date" @sort-change="$sortChange" label="发布日期"                                v-if="$check_field('get','release_date')" min-width="200">
                                      <template slot-scope="scope">
                      {{ $toTime(scope.row["release_date"],"yyyy-MM-dd") }}
                                        </template>
                                </el-table-column>
                                                    				        
        
                                
      <el-table-column sortable prop="create_time" label="创建时间" min-width="200">
        <template slot-scope="scope">
          {{ $toTime(scope.row["create_time"],"yyyy-MM-dd hh:mm:ss") }}
        </template>
      </el-table-column>

      <el-table-column sortable prop="update_time" label="更新时间" min-width="200">
        <template slot-scope="scope">
          {{ $toTime(scope.row["update_time"],"yyyy-MM-dd hh:mm:ss") }}
        </template>
      </el-table-column>

        
        
        
        
        

                <el-table-column fixed="right" label="操作" min-width="120" v-if="$check_action('/master_lecture_hall/table','set') || $check_action('/master_lecture_hall/view','set') || $check_action('/master_lecture_hall/view','get')
					 ">
        

      <template slot-scope="scope">
        <router-link class="el-button el-button--small is-plain el-button--success" style="margin: 5px !important;"
                     v-if="$check_action('/master_lecture_hall/table','set') || $check_action('/master_lecture_hall/view','set') || $check_action('/master_lecture_hall/view','get')"
                                 :to="'./view?' + field + '=' + scope.row[field]"
                                 size="small">
          <span>详情</span>
        </router-link>
                                                            <router-link v-if="$check_comment('/master_lecture_hall/table')" class="el-button el-button--small is-plain el-button--primary"
                             :to="'../comment/table?size=10&page=1&source_table=master_lecture_hall&source_field=' + field + '&source_id=' + scope.row[field]" size="small">
                  查看评论
                </router-link>
                                  		  		              </template>
    </el-table-column>

    </el-table>
						    <!-- 分页器 -->
    <div class="mt text_center">
      <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
                     :current-page="query.page" :page-sizes="[7, 10, 30, 100]" :page-size="query.size"
                     layout="total, sizes, prev, pager, next, jumper" :total="count">
      </el-pagination>
    </div>
    <!-- /分页器 -->
                                                                            <el-dialog
                title="视频详情"
                :visible.sync="vuser_ideo_contentPlayerModalVisible"
                width="30%"
            >
              <video id="vuser_ideo_contentPlayer" :src="vuser_ideo_contentVideoUrl" autoplay="autoplay" width="100%" controls>
                您的浏览器不支持Video标签。
              </video>
              <span slot="footer" class="dialog-footer">
				<el-button @click="vuser_ideo_contentCancelModalVisible">取 消</el-button>
				</span>
            </el-dialog>
                                                                <el-dialog title="重要提醒" :visible.sync="showModal" width="400px" :before-close="closeModal">
			<div style="text-align: center">
				<p style="margin-bottom: 16px; font-size: 16px; color: #333;">
				当前有数据达到预警值！
				</p>
				<p style="color: #666;">{{ message }}</p>
			</div>
			<div slot="footer" class="dialog-footer">
				<el-button @click="closeModal">取消</el-button>
				<el-button type="primary" @click="closeModal">确定</el-button>
			</div>
		</el-dialog>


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
			    				    					        // 弹框
        showModal: false,
        // 获取数据地址
        url_get_list: "~/api/master_lecture_hall/get_list",
        url_del: "~/api/master_lecture_hall/del?",

        // 字段ID
        field: "master_lecture_hall_id",
        // 查询
        query: {
          "size":  7,
          "page": 1,
                                                                      "title_name": "",
                                                                                                          "name_of_instructor": "",
                                                                                                                                                                                                                    "login_time": "",
          "create_time": "",
					"orderby": `create_time desc`
        },

                  // 数据
        list: [],
                                                                                                                                                    vuser_ideo_contentPlayerModalVisible:false,
                      vuser_ideo_contentVideoUrl:"",
                                                                                                                                                                                                                                                                                                                      		  		  message: '',
		        // 控制展开状态
				isExpandAll: true,
				// 存储展开的行
				expandKeys: [],
        prevSelection: [],
      }
    },
    methods: {
  	    	                // 关闭弹框
      closeModal(){
        this.showModal = false;
      },
        		  /**
		   * @description 获取到列表事件
		   * @param {Object} res 响应结果
		   */
		  get_list_after: function get_list_after(res, func, url) {
		  	let _this = this
				    			    			    			    			    			    			  },
        
        
                                                                                                                                                                                                                                                                                        
        
        
        
                                                                                                                                                    vuser_ideo_contentVideoPlay(v) {
                this.vuser_ideo_contentVideoUrl = v
                this.vuser_ideo_contentPlayerModalVisible = true
              },

                    vuser_ideo_contentCancelModalVisible(){
                this.vuser_ideo_contentVideoUrl = ""
                this.vuser_ideo_contentPlayerModalVisible = false
              },
                                                                                                              async delInfo() {
            var list = this.selection;
            if (list.length === 0) {
              this.$message({
                type: 'info',
                message: '选择对象不能为空!'
              });
              return;
            }
        for (let i = 0; i < list.length; i++) {
					let type = list[i];
					let res
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  				}
            this.$confirm('删除后数据将无法恢复，请确认是否删除？', '提示', {
              confirmButtonText: '确定',
              cancelButtonText: '取消',
              type: 'warning'
            }).then(async () => {
                      await this.delAll(list);
                    }).catch(() => {
              this.$message({
                type: 'info',
                message: '已取消删除'
              });
            });
          },
		      deleteRow(index, rows) {
        rows.splice(index, 1);
      },
          },
	    created() {
                                                                                                                                                                                                                            }
  }
</script>

<style type="text/css">
  .bg {
    background: white;
  }

  .form.p_4 {
    padding: 1rem;
  }

  .form .el-input {
    width: initial;
  }

  .mt {
    margin-top: 1rem;
  }

  .text_center {
    text-align: center;
  }

  .float-right {
    float: right;
  }


  .modal_wrap{
    width: 100vw;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    background: rgba(0,0,0,0.5);
    z-index: 9999999999;
  }
  .el-date-editor .el-range-separator{
  	width: 10% !important;
  }
  .num_range {
    display: flex;
    align-items: center;
  }
  
  .num_range_span {
    font-size: 28px;
  }
  td > .cell > a, td > .cell > span, td > .cell {
		display: -webkit-box;
		-webkit-box-orient: vertical;
		-webkit-line-clamp: 3;
		overflow: hidden;
		text-overflow: ellipsis;
	}
  .expand-all {
		margin-top: 10px;
	}
	.el-table__indent, .el-table__placeholder {
		display: inline-block !important;
	}
</style>
