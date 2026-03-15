<template>
  <el-main class="bg table_wrap">
    <el-form label-position="right" :model="query" class="form p_4" label-width="120">
      <el-row class="rows row1">

          
                                                              <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="典籍名称">
                                                      <el-input v-model="query.name_of_class_nameics"></el-input>
                                                </el-form-item>
                    </el-col>
                                                                                                                                                                      <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="典籍作者">
                                                      <el-input v-model="query.book_author"></el-input>
                                                </el-form-item>
                    </el-col>
                                                                      <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="成书年代">
                                                      <el-input v-model="query.book_age"></el-input>
                                                </el-form-item>
                    </el-col>
                                                                                                                                        </el-row>
      <el-row class="rows row2">
      	<el-col :xs="24" :sm="24" :lg="24" class="search_btn_wrap search_btns">
         <el-col :xs="24" :sm="10" :lg="8" class="search_btn_1 search_btn_wrap_1 btns">
                              <el-button type="primary" @click="search()" class="search_btn_find">查询</el-button>
                <el-button @click="reset()" style="margin-right: 74px;" class="search_btn_reset">重置</el-button>
                                                                    <el-button v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/table','add') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','add')" @click="$router.push('./view?')" class="add">添加</el-button>
            <el-button v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/table','del') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','del')" class="search_btn_del" type="danger" @click="delInfo()">删除</el-button>
                        </el-col>
       
        </el-col>
      </el-row>
    </el-form>
	    <el-table :data="list" @selection-change="selectionChange" @sort-change="$sortChange" style="width: 100%" id="dataTable" row-key="class_nameics_of_traditional_chinese_medicine_id" :tree-props="{ children: 'children', hasChildren: 'hasChildren' }"
			:default-expand-all="isExpandAll" ref="tableRef">
	                <el-table-column fixed type="selection" tooltip-effect="dark" width="55">
            </el-table-column>
                                                  <el-table-column prop="name_of_class_nameics" @sort-change="$sortChange" label="典籍名称"                                v-if="$check_field('get','name_of_class_nameics')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['name_of_class_nameics'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="class_nameification_of_class_nameical_books" @sort-change="$sortChange" label="典籍分类"                                v-if="$check_field('get','class_nameification_of_class_nameical_books')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['class_nameification_of_class_nameical_books'] }}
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
                                              <el-table-column prop="annexes_of_class_nameical_books" @sort-change="$sortChange" label="典籍附件"                                v-if="$check_field('get','annexes_of_class_nameical_books')" min-width="200">
                                      <template slot-scope="scope">
                      <a :href="$fullUrl(scope.row['annexes_of_class_nameical_books'])" target="_blank" style="color: rgb(64, 158, 255);">点击下载</a>
                    </template>
                                </el-table-column>
                                              <el-table-column prop="book_author" @sort-change="$sortChange" label="典籍作者"                                v-if="$check_field('get','book_author')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['book_author'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="book_age" @sort-change="$sortChange" label="成书年代"                                v-if="$check_field('get','book_age')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['book_age'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="main_contents" @sort-change="$sortChange" label="主要内容"                                v-if="$check_field('get','main_contents')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['main_contents'] }}
                                        </template>
                  }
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

        
        
        
        
        

                <el-table-column fixed="right" label="操作" min-width="120" v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/table','set') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','set') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','get')
					 ">
        

      <template slot-scope="scope">
        <router-link class="el-button el-button--small is-plain el-button--success" style="margin: 5px !important;"
                     v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/table','set') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','set') || $check_action('/class_nameics_of_traditional_chinese_medicine/view','get')"
                                 :to="'./view?' + field + '=' + scope.row[field]"
                                 size="small">
          <span>详情</span>
        </router-link>
                                                            <router-link v-if="$check_comment('/class_nameics_of_traditional_chinese_medicine/table')" class="el-button el-button--small is-plain el-button--primary"
                             :to="'../comment/table?size=10&page=1&source_table=class_nameics_of_traditional_chinese_medicine&source_field=' + field + '&source_id=' + scope.row[field]" size="small">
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
        url_get_list: "~/api/class_nameics_of_traditional_chinese_medicine/get_list",
        url_del: "~/api/class_nameics_of_traditional_chinese_medicine/del?",

        // 字段ID
        field: "class_nameics_of_traditional_chinese_medicine_id",
        // 查询
        query: {
          "size":  7,
          "page": 1,
                                                                      "name_of_class_nameics": "",
                                                                                                                                                                                              "book_author": "",
                                                                                                          "book_age": "",
                                                                                                                                                            "login_time": "",
          "create_time": "",
					"orderby": `create_time desc`
        },

                  // 数据
        list: [],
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
