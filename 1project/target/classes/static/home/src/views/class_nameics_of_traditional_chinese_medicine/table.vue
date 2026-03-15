<template>
	<div class="page_user" id="user_address">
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
							<!-- 中医典籍 -->
							<div><span>中医典籍</span></div>
							<table_class_nameics_of_traditional_chinese_medicine v-if="$check_action('/class_nameics_of_traditional_chinese_medicine/table','get')"></table_class_nameics_of_traditional_chinese_medicine>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>


<script>
	import list_admin_menu_user from "@/components/diy/list_admin_menu_user.vue";
	import table_class_nameics_of_traditional_chinese_medicine from "../../components/diy/table_class_nameics_of_traditional_chinese_medicine.vue";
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
			table_class_nameics_of_traditional_chinese_medicine,
		},
	};
</script>

<style scoped>
	.container {
		min-height: 800px;
	}
</style>
