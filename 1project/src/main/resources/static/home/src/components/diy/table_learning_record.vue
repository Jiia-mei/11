<template>
  <el-main class="bg table_wrap">
    <el-form label-position="right" :model="query" class="form p_4" label-width="120">
      <el-row class="rows row1">

          
                                                                                                                                                                                              <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="学习类型">
                                                      <el-select v-model="query.types_of_learning">
                                                                  <el-option v-for="o in list_types_of_learning" :key="o" :label="o"
                                             :value="o">
                                  </el-option>
                                                            </el-select>
                                                </el-form-item>
                    </el-col>
                                                                                                                                        </el-row>
      <el-row class="rows row2">
      	<el-col :xs="24" :sm="24" :lg="24" class="search_btn_wrap search_btns">
         <el-col :xs="24" :sm="10" :lg="8" class="search_btn_1 search_btn_wrap_1 btns">
                              <el-button type="primary" @click="search()" class="search_btn_find">查询</el-button>
                <el-button @click="reset()" style="margin-right: 74px;" class="search_btn_reset">重置</el-button>
                                                                    <el-button v-if="$check_action('/learning_record/table','add') || $check_action('/learning_record/view','add')" @click="$router.push('./view?')" class="add">添加</el-button>
            <el-button v-if="$check_action('/learning_record/table','del') || $check_action('/learning_record/view','del')" class="search_btn_del" type="danger" @click="delInfo()">删除</el-button>
                        </el-col>
       
        </el-col>
      </el-row>
    </el-form>
	    <el-table :data="list" @selection-change="selectionChange" @sort-change="$sortChange" style="width: 100%" id="dataTable" row-key="learning_record_id" :tree-props="{ children: 'children', hasChildren: 'hasChildren' }"
			:default-expand-all="isExpandAll" ref="tableRef">
	                <el-table-column fixed type="selection" tooltip-effect="dark" width="55">
            </el-table-column>
                                                  <el-table-column prop="ordinary_user" @sort-change="$sortChange" label="普通用户"                                v-if="$check_field('get','ordinary_user')" min-width="200">
                                      <template slot-scope="scope">
                      {{ get_user_ordinary_user(scope.row['ordinary_user']) }}
                    </template>
                                </el-table-column>
                                              <el-table-column prop="user_name" @sort-change="$sortChange" label="用户姓名"                                v-if="$check_field('get','user_name')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['user_name'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="learning_name" @sort-change="$sortChange" label="学习名称"                                v-if="$check_field('get','learning_name')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['learning_name'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="learning_duration" @sort-change="$sortChange" label="学习时长"                                v-if="$check_field('get','learning_duration')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['learning_duration'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="types_of_learning" @sort-change="$sortChange" label="学习类型"                                v-if="$check_field('get','types_of_learning')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['types_of_learning'] }}
                                        </template>
                  }
                                </el-table-column>
                                              <el-table-column prop="study_date" @sort-change="$sortChange" label="学习日期"                                v-if="$check_field('get','study_date')" min-width="200">
                                      <template slot-scope="scope">
                      {{ $toTime(scope.row["study_date"],"yyyy-MM-dd") }}
                                        </template>
                                </el-table-column>
                                              <el-table-column prop="learning_notes" @sort-change="$sortChange" label="学习备注"                                v-if="$check_field('get','learning_notes')" min-width="200">
                  {
                    <template slot-scope="scope">
                      {{ scope.row['learning_notes'] }}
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

        
        
        
        
        

                <el-table-column fixed="right" label="操作" min-width="120" v-if="$check_action('/learning_record/table','set') || $check_action('/learning_record/view','set') || $check_action('/learning_record/view','get')
					 ">
        

      <template slot-scope="scope">
        <router-link class="el-button el-button--small is-plain el-button--success" style="margin: 5px !important;"
                     v-if="$check_action('/learning_record/table','set') || $check_action('/learning_record/view','set') || $check_action('/learning_record/view','get')"
                                 :to="'./view?' + field + '=' + scope.row[field]"
                                 size="small">
          <span>详情</span>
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
        url_get_list: "~/api/learning_record/get_list",
        url_del: "~/api/learning_record/del?",

        // 字段ID
        field: "learning_record_id",
        // 查询
        query: {
          "size":  7,
          "page": 1,
                                                                                                                                                                                      "types_of_learning": "",
                                                                                                                                                            "login_time": "",
          "create_time": "",
					"orderby": `create_time desc`
        },

                  // 数据
        list: [],
                                                                                                                                                                                                                                                                                        // 用户列表
                list_user_ordinary_user: [],
                                                                                                                                                                        // 学习类型列表
                list_types_of_learning: ['线下课程','自主阅读','实操练习','其他'],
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
        
                  get_list_before(param){
            var user_group = this.$store.state.user.user_group;
            if(user_group != "管理员"){
                                  let sqlwhere = "(";
                                                                      if(user_group=="普通用户"){
                            sqlwhere+= "ordinary_user = " + this.$store.state.user.user_id + " or ";
                          }
                                                                                                                                                                                                                                                                                                                                      if (sqlwhere.length>1){
                    sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
                    sqlwhere += ")";
                    param["sqlwhere"] = sqlwhere;
                  }
                            }
            return param;
          },
        
                                                                                                                                                                                                                                                                                                                                    
        
        
        
                                  /**
               * 获取普通用户用户列表
               */
              async get_list_user_ordinary_user() {
                var json = await this.$get("~/api/user/get_list?user_group=普通用户");
                if(json.result && json.result.list){
                  this.list_user_ordinary_user = json.result.list;
                }
                else if(json.error){
                  console.error(json.error);
                }
              },

              get_user_ordinary_user(id){
                var obj = this.list_user_ordinary_user.getObj({"user_id":id});
                var ret = "";
                if(obj){
                  ret = obj.nickname+"-"+obj.username;
                  // if(obj.nickname){
                  // 	ret = obj.nickname;
                  // }
                  // else{
                  // 	ret = obj.username;
                  // }
                }
                return ret;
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
                                                                      this.get_list_user_ordinary_user();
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
