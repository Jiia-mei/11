<!-- // 考试优化开始 -->
<template>
  <div class="page_user exam_view" id="user_address">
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
            <div class="card_address pl-2">
              <!-- 答题记录 -->
              <div><span>答题记录</span></div>
              <exam_log_table></exam_log_table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>


<script>
  import list_admin_menu_user from "@/components/diy/list_admin_menu_user.vue";
  import exam_log_table from "../../components/diy/exam/exam_log_table.vue";
  export default {
    data() {
      return {
      };
    },
    mounted() {
    },
    methods: {
    },
    components: {
      list_admin_menu_user,
      exam_log_table,
    },
  };
</script>

<style scoped>
  .container {
    min-height: 800px;
  }
</style>
<!-- // 考试优化结束 -->