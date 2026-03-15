package com.project.demo.controller;

import com.project.demo.entity.OnlineLearning;
import com.project.demo.service.OnlineLearningService;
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
 * 在线学习：(OnlineLearning)表控制层
 *
 */
@RestController
@RequestMapping("/online_learning")
public class OnlineLearningController extends BaseController<OnlineLearning, OnlineLearningService> {

    /**
     * 在线学习对象
     */
    @Autowired
    public OnlineLearningController(OnlineLearningService service) {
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
        OnlineLearning online_learning = new OnlineLearning();
            online_learning.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                            online_learning.setCourse_type(paramMap.get("course_type")==null?null:String.valueOf(paramMap.get("course_type")));
                            online_learning.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                            if (paramMap.get("release_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("release_date" )))) {
            String timStr = String.valueOf(paramMap.get("release_date" ));
            online_learning.setRelease_date(parseToTimestamp(timStr));
        } else {
            online_learning.setRelease_date(null);
        }
                            online_learning.setCourse_introduction(paramMap.get("course_introduction")==null?null:String.valueOf(paramMap.get("course_introduction")));
                        online_learning.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        online_learning.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        online_learning.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            online_learning.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(online_learning);
        System.out.println("在线学习新增成功");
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
        OnlineLearning online_learning = new OnlineLearning();
            online_learning.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                    online_learning.setCourse_type(paramMap.get("course_type")==null?null:String.valueOf(paramMap.get("course_type")));
                    online_learning.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                    if (paramMap.get("release_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("release_date" )))) {
            String timStr = String.valueOf(paramMap.get("release_date" ));
            online_learning.setRelease_date(parseToTimestamp(timStr));
        } else {
            online_learning.setRelease_date(null);
        }
                    online_learning.setCourse_introduction(paramMap.get("course_introduction")==null?null:String.valueOf(paramMap.get("course_introduction")));
                online_learning.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        online_learning.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        online_learning.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            this.setEntity(queryMap,configMap,online_learning);
        System.out.println("在线学习修改成功");
        return success(1);
    }




}
