<template>
  <div class="list_menu diy_menu">
    <router-link
            to="/user_center/index"
            class="menu_item"
            :class="{ selected: this.$route.path=== '/user_center/index'}"
     >
      <span class="left_span">个人首页</span>
      <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
    </router-link>
          <router-link
          to="/ordinary_user/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/ordinary_user/table'}"
          v-if="$check_action('/ordinary_user/table','get')">
        <span class="left_span">{{ $page_title("/ordinary_user/table") || 普通用户 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/course_type/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/course_type/table'}"
          v-if="$check_action('/course_type/table','get')">
        <span class="left_span">{{ $page_title("/course_type/table") || 课程类型 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/online_learning/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/online_learning/table'}"
          v-if="$check_action('/online_learning/table','get')">
        <span class="left_span">{{ $page_title("/online_learning/table") || 在线学习 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/class_nameics_of_traditional_chinese_medicine/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/class_nameics_of_traditional_chinese_medicine/table'}"
          v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/table','get')">
        <span class="left_span">{{ $page_title("/class_nameics_of_traditional_chinese_medicine/table") || 中医典籍 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/type_of_traditional_chinese_medicine/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/type_of_traditional_chinese_medicine/table'}"
          v-if="$check_action('/type_of_traditional_chinese_medicine/table','get')">
        <span class="left_span">{{ $page_title("/type_of_traditional_chinese_medicine/table") || 中医类型 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/propaganda_of_traditional_chinese_medicine/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/propaganda_of_traditional_chinese_medicine/table'}"
          v-if="$check_action('/propaganda_of_traditional_chinese_medicine/table','get')">
        <span class="left_span">{{ $page_title("/propaganda_of_traditional_chinese_medicine/table") || 中医宣传 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/master_lecture_hall/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/master_lecture_hall/table'}"
          v-if="$check_action('/master_lecture_hall/table','get')">
        <span class="left_span">{{ $page_title("/master_lecture_hall/table") || 名师讲堂 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/inheritance_activities/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/inheritance_activities/table'}"
          v-if="$check_action('/inheritance_activities/table','get')">
        <span class="left_span">{{ $page_title("/inheritance_activities/table") || 传承活动 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/enrollment_information/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/enrollment_information/table'}"
          v-if="$check_action('/enrollment_information/table','get')">
        <span class="left_span">{{ $page_title("/enrollment_information/table") || 报名信息 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/learning_record/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/learning_record/table'}"
          v-if="$check_action('/learning_record/table','get')">
        <span class="left_span">{{ $page_title("/learning_record/table") || 学习记录 }}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
          <router-link
              to="/exam/table"
              class="menu_item"
              :class="{ selected: this.$route.path=== '/exam/table'}"
              v-if="$check_action('/exam/table','get')">
        <span class="left_span">{{$page_title("/exam/table") || "在线测试"}}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
  <router-link
              to="/user/collect"
              class="menu_item"
              :class="{ selected: this.$route.path=== '/user/collect'}"
              v-if="$check_action('/collect/list','get')">
        <span class="left_span">{{$page_title("/collect/list") || "收藏记录"}}</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
  </router-link>
  <router-link
      to="/user/praise"
      class="menu_item"
      :class="{ selected: this.$route.path === '/user/praise' }" 
      v-if="$check_action('/praise/list','get')">
      <span class="left_span">{{$page_title("/praise/list") || "点赞记录"}}</span>
      <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
    </router-link>
	<router-link
	            to="/comment/table"
	            class="menu_item"
	            :class="{ selected: this.$route.path=== '/comment/table'}"
	            v-if="$check_action('/comment/table','get')">
	      <span class="left_span">{{$page_title("/comment/table") || "评论管理"}}</span>
	      <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
	</router-link>
  </div>
</template>

<script>
import mixin from "@/mixins/page.js";
export default {
  mixins: [mixin],
  data() {
    return {
    };
  },
  mounted() {
  },
  methods: {
  },

  components: {
  },
};
</script>

<style scoped>
.list_menu {
  flex: 0 0 25%;
  border-bottom: 1px solid #eee;
}
.menu_item {
  display: flex;
  justify-content: space-between;
  padding: 15px 20px;
  border: 1px solid #eee;
  border-bottom: none;
  background-color: #fff;
}
.menu_item.selected {
  background-color: #000;
}
.menu_item.selected span {
  color: #fff ;
}
.content {
  flex: 0 0 74%;
}
</style>
