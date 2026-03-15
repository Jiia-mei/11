package com.project.demo.controller;

import com.project.demo.entity.LearningRecord;
import com.project.demo.service.LearningRecordService;
import com.alibaba.fastjson.JSON;
import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.util.StringUtils;

import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.*;


/**
 * 学习记录：(LearningRecord)表控制层
 *
 */
@RestController
@RequestMapping("/learning_record")
public class LearningRecordController extends BaseController<LearningRecord, LearningRecordService> {

    /**
     * 学习记录对象
     */
    @Autowired
    public LearningRecordController(LearningRecordService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        paramMap.entrySet().removeIf(entry -> {
            Object value = entry.getValue();
            return value instanceof String && ((String) value).isEmpty();
        });
        LearningRecord learning_record = new LearningRecord();
            learning_record.setOrdinary_user(paramMap.get("ordinary_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("ordinary_user"))));
                            learning_record.setUser_name(paramMap.get("user_name")==null?null:String.valueOf(paramMap.get("user_name")));
                            learning_record.setLearning_name(paramMap.get("learning_name")==null?null:String.valueOf(paramMap.get("learning_name")));
                            learning_record.setLearning_duration(paramMap.get("learning_duration")==null?null:String.valueOf(paramMap.get("learning_duration")));
                            learning_record.setTypes_of_learning(paramMap.get("types_of_learning")==null?null:String.valueOf(paramMap.get("types_of_learning")));
                            if (paramMap.get("study_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("study_date" )))) {
            String timStr = String.valueOf(paramMap.get("study_date" ));
            learning_record.setStudy_date(parseToTimestamp(timStr));
        } else {
            learning_record.setStudy_date(null);
        }
                            learning_record.setLearning_notes(paramMap.get("learning_notes")==null?null:String.valueOf(paramMap.get("learning_notes")));
                            learning_record.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(learning_record);
        System.out.println("学习记录新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        paramMap.entrySet().removeIf(entry -> {
            Object value = entry.getValue();
            return value instanceof String && ((String) value).isEmpty();
        });
        LearningRecord learning_record = new LearningRecord();
            learning_record.setOrdinary_user(paramMap.get("ordinary_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("ordinary_user"))));
                    learning_record.setUser_name(paramMap.get("user_name")==null?null:String.valueOf(paramMap.get("user_name")));
                    learning_record.setLearning_name(paramMap.get("learning_name")==null?null:String.valueOf(paramMap.get("learning_name")));
                    learning_record.setLearning_duration(paramMap.get("learning_duration")==null?null:String.valueOf(paramMap.get("learning_duration")));
                    learning_record.setTypes_of_learning(paramMap.get("types_of_learning")==null?null:String.valueOf(paramMap.get("types_of_learning")));
                    if (paramMap.get("study_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("study_date" )))) {
            String timStr = String.valueOf(paramMap.get("study_date" ));
            learning_record.setStudy_date(parseToTimestamp(timStr));
        } else {
            learning_record.setStudy_date(null);
        }
                    learning_record.setLearning_notes(paramMap.get("learning_notes")==null?null:String.valueOf(paramMap.get("learning_notes")));
                    this.setEntity(queryMap,configMap,learning_record);
        System.out.println("学习记录修改成功");
        return success(1);
    }




}
