<template>
    <div class="page_exam page_details" id="exam_view">
        <div class="warp exam_warp" v-if="$check_exam('/exam/list', 'answers')">
            <div class="container exam-detail">
                <div class="row row_exam">
                    <div v-if="!if_answered && form.duration > 0" class="countdown">
                        距离考试结束还有：<span>{{minutes+":"+seconds}}</span>
                    </div>
                    <!-- // 考试优化开始 -->
                    <div v-if="if_answered && reuse_state" class="countdown">
                        <el-button type="text" @click="reset">重新答题</el-button>
                        <el-button type="text" @click="toLogPage">答题记录</el-button>
                    </div>
                    <!-- // 考试优化结束 -->
                    <div class="col-24 col-lg-24 col-md-24">
                        <div v-if="if_answered" class="col-24 col-lg-24 col-md-24">
                            <div class="title_margin" style="margin-bottom: 20px" v-if="score_state===0">未评分</div>
                            <div class="title_margin" style="margin-bottom: 20px" v-else>已评分，得分：<span style="color: red">{{answer_form.score}}</span></div>
                        </div>
                    </div>
                    <div v-for="(o,i) in question_list" :key="o">
                        <div class="title_margin" v-if="o.type === '单选题'">
                            {{o.question_order+'.单选题：'+o.title+"   ("+o.score+"分)"}}
                            <span v-if="if_answered" class="score_show">--------{{answer_scores[i]}}分</span>
                        </div>
                        <div class="title_margin" v-else-if="o.type === '多选题'">
                            {{o.question_order+'.多选题：'+o.title+"   ("+o.score+"分)"}}
                            <span v-if="if_answered" class="score_show">--------{{answer_scores[i]}}分</span>
                        </div>
                        <div class="title_margin" v-else-if="o.type === '判断题'">
                            {{o.question_order+'.判断题：'+o.title+"   ("+o.score+"分)"}}
                            <span v-if="if_answered" class="score_show">--------{{answer_scores[i]}}分</span>
                        </div>
                        <div class="title_margin" v-else-if="o.type === '填空题'">
                            {{o.question_order+'.填空题：'+o.title+"   ("+o.score+"分)"}}
                            <span v-if="if_answered" class="score_show">
                                <span v-if="score_state===0">--------未评分</span>
                                <span v-else>--------{{answer_scores[i]}}分</span>
						    </span>
                        </div>
                        <div class="title_margin" v-else>
                            {{o.question_order+'.主观题：'+o.title+"   ("+o.score+"分)"}}
                            <span v-if="if_answered" class="score_show">
							<span v-if="score_state===0">--------未评分</span>
							<span v-else>--------{{answer_scores[i]}}分</span>
						</span>
                        </div>
                        <div v-if="o.type === '单选题'">
                            <label style="margin-right: 20px;" v-for="q in get_question_list(o.question_item)">
                                <input :disabled="if_answered" :name="o.title" type="radio" :value="q" v-model="answers[i]"/>{{q}}
                            </label>
                            <div class="score_show" v-if="if_answered && reference_answers[i]">
                                参考答案：{{reference_answers[i]}}
                            </div>
                            <!-- // 考试优化开始 -->
                            <div class="score_show" v-if="if_answered && answer_analysis[i]">
                                答案解析：{{answer_analysis[i]}}
                            </div>
                            <!-- // 考试优化结束 -->
                        </div>
                        <div v-else-if="o.type === '多选题'">
                            <label style="margin-right: 20px;" v-for="q in get_question_list(o.question_item)">
                                <input :disabled="if_answered" :name="o.title" type="checkbox" :value="q" v-model="answers[i]"/>{{q}}
                            </label>
                            <div class="score_show" v-if="if_answered && reference_answers[i]">
                                参考答案：{{reference_answers[i]}}
                            </div>
                            <!-- // 考试优化开始 -->
                            <div class="score_show" v-if="if_answered && answer_analysis[i]">
                                答案解析：{{answer_analysis[i]}}
                            </div>
                            <!-- // 考试优化结束 -->
                        </div>
                        <div v-else-if="o.type === '判断题'">
                            <label style="margin-right: 20px;" v-for="q in get_question_list(o.question_item)">
                                <input :disabled="if_answered" :name="o.title" type="radio" :value="q" v-model="answers[i]"/>{{q}}
                            </label>
                            <div class="score_show" v-if="if_answered && reference_answers[i]">
                                参考答案：{{reference_answers[i]}}
                            </div>
                            <!-- // 考试优化开始 -->
                            <div class="score_show" v-if="if_answered && answer_analysis[i]">
                                答案解析：{{answer_analysis[i]}}
                            </div>
                            <!-- // 考试优化结束 -->
                        </div>
                        <div v-else-if="o.type === '填空题'">
                            <input :name="o.title" :disabled="if_answered" style="width: 500px" v-model="answers[i]" />
                            <div class="score_show" v-if="if_answered">
                                参考答案：{{reference_answers[i]}}
                            </div>
                            <!-- // 考试优化开始 -->
                            <div class="score_show" v-if="if_answered && answer_analysis[i]">
                                答案解析：{{answer_analysis[i]}}
                            </div>
                            <!-- // 考试优化结束 -->
                        </div>
                        <div v-else-if="o.type === '主观题'">
                            <textarea :name="o.title" type="" :disabled="if_answered" style="width: 500px" rows="3" cols="20" v-model="answers[i]" ></textarea>
                            <div class="score_show" v-if="if_answered">
                                参考答案：{{reference_answers[i]}}
                            </div>
                            <!-- // 考试优化开始 -->
                            <div class="score_show" v-if="if_answered && answer_analysis[i]">
                                答案解析：{{answer_analysis[i]}}
                            </div>
                            <!-- // 考试优化结束 -->
                        </div>
                    </div>

                  <div v-if="if_answered" class="title_margin">
                    <div>
                      <span>评语：</span>
                      <textarea
                          type=""
                          :disabled="true"
                          style="width: 500px"
                          rows="3"
                          cols="20"
                          v-model="answer_form.comment_desc"
                      ></textarea>
                    </div>
                  </div>

                  <div class="title_margin">
                        <div>
                            <span>提交人：</span>
                            <input :disabled="true" style="width: 500px" v-model="submit_user_str" />
                        </div>
                    </div>
                </div>
                <div class="row answer_submit_button">
                    <div class="col-12">
                        <div class="btn_box">
                            <button v-if="!if_answered" class="answer_btn_submit" @click="submit()"><span>提交</span></button>
                            <button class="answer_btn_cancel" @click="cancel()"><span>取消</span></button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    import mixin from "@/mixins/page.js";
    export default {
        mixins: [mixin],
        components: {
        },
        data() {
            return {
                field: "exam_id",
                url_add: "~/api/user_answer/add?",
                url_set: "~/api/user_answer/set?",
                url_get_obj: "~/api/exam/get_obj?",
                url_upload: "~/api/user_answer/upload?",

                query: {
                    exam_id: 0,
                },

                form: {
                    exam_id: 0,
                    name: "",
                    duration: 0,
                    score: 0,
                    status: "启用"
                },
                url_get_question_list: "~/api/exam_question/get_list?",
                question_list:[],
                answers:[],
                submit_user_str:"",
                answer_form:{
                    user_answer_id:0,
                    user_id:0,
                    exam_id:0,
                    score:0,
                    score_state:0,
                    answers:[],
                    score_detail:[],
                    objective_score:0,
                    subjective_score:0,
                    nickname:"",
                    comment_desc:"",
                },
                if_answered:false,
                maxtime:0,
                minutes:0,
                seconds:0,
                timer:"",
                score_state:0,
                answer_scores:[],
                reference_answers:[],
                // 考试优化开始
				answer_analysis: [],
                reuse_state: false,
				// 考试优化结束
            };
        },
        methods: {
            // 考试优化开始
			reset() {
				// 重置答案数组，需要区分多选题和其他题型
				this.answers = this.question_list.map(q => q.type === '多选题' ? [] : '');
				// 重置分数数组
				this.answer_scores = new Array(this.question_list.length).fill(0);
				// 重置参考答案数组
				this.reference_answers = new Array(this.question_list.length).fill('');
				// 重置答题状态
				this.if_answered = false;
				// 重置答题表单，确保包含所有必要字段
				this.answer_form = {
						user_id: this.user.user_id,
						exam_id: this.query.exam_id,
						answers: [],
						score_detail: [],
						score: 0,
						score_state: 0,
						objective_score: 0,
						subjective_score: 0,
						nickname: this.user.nickname,
						comment_desc: ''
				};
				// 重置评分状态
				this.score_state = 0;
				// 重置倒计时
                if (this.form.duration > 0) {
					clearInterval(this.timer);
					this.maxtime = this.form.duration * 60;
					this.timer = window.setInterval(() => {
							setTimeout(this.set_countdown(), 0)
					}, 1000);
				}
			},
			toLogPage() {
				this.$router.push({
					path: "/log_table/table",
					query: {
						exam_id: this.query.exam_id
					}
				});
			},
			// 考试优化结束
            async get_obj_after(){
                // 考试优化开始
                const exam = await this.$get("~/api/exam/get_obj?exam_id=" + this.query.exam_id);
                if (exam.result.obj.reuse_state == '启用'){
                    this.reuse_state = true;
                }else{
                    this.reuse_state = false;
                }
                // 考试优化结束

                let userJson = await this.$get("~/api/user/get_obj?user_id="+this.$store.state.user.user_id);
                if(userJson.result){
                    this.submit_user_str = userJson.result.obj.username+"-"+userJson.result.obj.nickname;
                    this.answer_form.user_id = userJson.result.obj.user_id;
                    this.answer_form.nickname = userJson.result.obj.nickname;
                    this.answer_form.comment_desc = userJson.result.obj.comment_desc;
                }else if(userJson.error){
                    console.error(userJson.error);
                }
                let json = await this.$get(this.url_get_question_list+"exam_id="+this.query.exam_id+"&orderby=question_order");
                if(json.result){
                    this.question_list = json.result.list;
                    for (let i=0;i<this.question_list.length;i++){
                        if (this.question_list[i].type==='多选题'){
                            this.answers[i]=[];
                        }else{
                            this.answers[i]="";
                        }
                    }
                }else if(json.error){
                    console.error(json.error);
                }
                // 考试优化开始
                let answerJsonList = await this.$get("~/api/user_answer/get_list?user_id="+this.answer_form.user_id+"&exam_id="+this.query.exam_id);

                let answerJson = {
					result:{
						obj:null
					}
				}
                // 遍历answerJsonList.result.list获取最新create_time时间数据
				answerJson.result.obj = answerJsonList.result.list.sort((a, b) => {
					return new Date(b.create_time) - new Date(a.create_time)
				})[0];
                // 考试优化结束
                if(answerJson.result && answerJson.result.obj != null){
                    this.answer_form = answerJson.result.obj;
                    this.score_state = answerJson.result.obj.score_state
                    this.answer_form.answers = JSON.parse(this.answer_form.answers);
                    this.answer_form.score_detail = JSON.parse(this.answer_form.score_detail);
                    for(let i=0;i<this.answer_form.answers.length;i++){
                        this.answers[i] = this.answer_form.answers[i].answer;
                        this.answer_scores[i] = this.answer_form.score_detail[i].score;
                        if (this.question_list[i].type==='单选题' || this.question_list[i].type==='判断题' || this.question_list[i].type==='多选题') {
                            if (this.answer_scores[i]!==this.question_list[i].score){
                                this.reference_answers[i]=this.question_list[i].answer;
                                // 考试优化开始
								this.answer_analysis[i]=this.question_list[i].answer_analysis;
								// 考试优化结束
                            }
                        }else{
                            this.reference_answers[i]=this.question_list[i].answer;
                            // 考试优化开始
                            this.answer_analysis[i]=this.question_list[i].answer_analysis;
                            // 考试优化结束
                        }
                    }
                    this.if_answered = true
                }else if(answerJson.error){
                    console.error(answerJson.error);
                }
                if (!this.if_answered && this.form.duration > 0){
                    this.maxtime = this.form.duration*60;
                    this.timer = window.setInterval(() => {
                        setTimeout(this.set_countdown(), 0)
                    }, 1000)
                }
            },
            get_question_list(question_str){
                // 考试优化开始
                let question_list = question_str ? question_str.replace(/\\n/g, '\n').split(/\n/).filter(item => item.trim() !== '') : [];
                // 考试优化结束
                return question_list;
            },
            submit_main(){
                let _this = this;
                _this.answer_form.exam_id = _this.query.exam_id;
				let objective = true;
                for (let i=0;i<_this.answers.length;i++){
                    let obj = {"exam_question_id":_this.question_list[i].exam_question_id,"answer":_this.answers[i]};
                    _this.answer_form.answers[i] = obj;
                    if (_this.question_list[i].type==='单选题' || _this.question_list[i].type==='判断题') {
                        if (_this.answers[i]===_this.question_list[i].answer){
                            let obj = {"exam_question_id":_this.question_list[i].exam_question_id,"score":_this.question_list[i].score};
                            _this.answer_form.score_detail[i] = obj;
                            _this.answer_form.objective_score = _this.answer_form.objective_score + _this.question_list[i].score;
                        }else {
                            let obj = {"exam_question_id":_this.question_list[i].exam_question_id,"score":0};
                            _this.answer_form.score_detail[i] = obj;
                        }
                    }else if (_this.question_list[i].type==='多选题'){
                        let flag = true;
                        let question_answer_list = _this.question_list[i].answer.split("|")
                        if (_this.answers[i].length!==question_answer_list.length){
                            flag = false;
                        }else {
                            for (let j=0;j<question_answer_list.length;j++){
                                if (_this.answers[i].indexOf(question_answer_list[j])===-1){
                                    flag = false;
                                    break;
                                }
                            }
                        }
                        if (flag){
                            let obj = {"question_id":_this.question_list[i].question_id,"score":_this.question_list[i].score};
                            _this.answer_form.score_detail[i] = obj;
                            _this.answer_form.objective_score = parseFloat(_this.answer_form.objective_score) + parseFloat(_this.question_list[i].score);
                        }else {
                            let obj = {"question_id":_this.question_list[i].question_id,"score":0};
                            _this.answer_form.score_detail[i] = obj;
                        }
                    }else{
                        let obj = {"question_id":_this.question_list[i].question_id,"score":0};
                        _this.answer_form.score_detail[i] = obj;
						objective = false;
                    }
                }
                _this.answer_form.answers = JSON.stringify(_this.answer_form.answers);
                _this.answer_form.score_detail = JSON.stringify(_this.answer_form.score_detail);
                _this.answer_form.score = parseFloat(_this.answer_form.subjective_score) + parseFloat(_this.answer_form.objective_score);
				_this.answer_form.score_state = objective ? 1 : 0;
                let url = _this.url_add;
                this.$post(url, _this.answer_form, function(json, status) {
                    console.log("提交结果：" ,json);
                    if (json.result) {
                        _this.events("submit_after", json, null);
                    } else if (json.error) {
                        _this.$toast(json.error.message, 'danger');
                    }
                });
            },
            submit_after(json,func){
              this.$toast('提交成功！', 'success');
              this.$router.push("/exam/list");
            },
            set_countdown(){
                if (this.maxtime >= 0) {
                    this.minutes = Math.floor(this.maxtime / 60);
                    this.seconds = Math.floor(this.maxtime % 60);
                    --this.maxtime;
                } else{
                    clearInterval(this.timer);
                    alert("时间到，结束!");
                    this.submit();
                }
            }
        },
        mounted() {
        },
    };
</script>

<style scoped>
    .title_margin{
        width: 1000px;
        margin-top: 20px;
    }
    .answer_submit_button{
        margin-top: 30px;
        padding-left: 70px;
        margin-bottom: 30px;
    }
    .answer_submit_button button{
        width: 100px;
        line-height: 40px;
        border-radius: 5px;
    }
    .answer_btn_submit{
        background-color: blue;
        margin-right: 20px;
        color: white;
    }
    .answer_btn_cancel{
    }
    .countdown{
        width: 1000px;
        margin-top: 20px;
    }
    .countdown span{
        color: red;
    }
    .score_show{
        color: red;
    }
</style>

