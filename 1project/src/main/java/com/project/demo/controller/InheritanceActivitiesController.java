package com.project.demo.controller;

import com.project.demo.entity.InheritanceActivities;
import com.project.demo.service.InheritanceActivitiesService;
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
 * 传承活动：(InheritanceActivities)表控制层
 *
 */
@RestController
@RequestMapping("/inheritance_activities")
public class InheritanceActivitiesController extends BaseController<InheritanceActivities, InheritanceActivitiesService> {

    /**
     * 传承活动对象
     */
    @Autowired
    public InheritanceActivitiesController(InheritanceActivitiesService service) {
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
        InheritanceActivities inheritance_activities = new InheritanceActivities();
            inheritance_activities.setActivity_name(paramMap.get("activity_name")==null?null:String.valueOf(paramMap.get("activity_name")));
                            inheritance_activities.setActivity_type(paramMap.get("activity_type")==null?null:String.valueOf(paramMap.get("activity_type")));
                            inheritance_activities.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                            inheritance_activities.setActivity_time(paramMap.get("activity_time")==null?null:String.valueOf(paramMap.get("activity_time")));
                            inheritance_activities.setActivity_location(paramMap.get("activity_location")==null?null:String.valueOf(paramMap.get("activity_location")));
                            inheritance_activities.setActivity_introduction(paramMap.get("activity_introduction")==null?null:String.valueOf(paramMap.get("activity_introduction")));
                        inheritance_activities.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        inheritance_activities.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        inheritance_activities.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            inheritance_activities.setEnrollment_information_limit_times(paramMap.get("enrollment_information_limit_times")==null?null:String.valueOf(paramMap.get("enrollment_information_limit_times")));
                inheritance_activities.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(inheritance_activities);
        System.out.println("传承活动新增成功");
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
        InheritanceActivities inheritance_activities = new InheritanceActivities();
            inheritance_activities.setActivity_name(paramMap.get("activity_name")==null?null:String.valueOf(paramMap.get("activity_name")));
                    inheritance_activities.setActivity_type(paramMap.get("activity_type")==null?null:String.valueOf(paramMap.get("activity_type")));
                    inheritance_activities.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                    inheritance_activities.setActivity_time(paramMap.get("activity_time")==null?null:String.valueOf(paramMap.get("activity_time")));
                    inheritance_activities.setActivity_location(paramMap.get("activity_location")==null?null:String.valueOf(paramMap.get("activity_location")));
                    inheritance_activities.setActivity_introduction(paramMap.get("activity_introduction")==null?null:String.valueOf(paramMap.get("activity_introduction")));
                inheritance_activities.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        inheritance_activities.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        inheritance_activities.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            inheritance_activities.setEnrollment_information_limit_times(paramMap.get("enrollment_information_limit_times")==null?null:String.valueOf(paramMap.get("enrollment_information_limit_times")));
                this.setEntity(queryMap,configMap,inheritance_activities);
        System.out.println("传承活动修改成功");
        return success(1);
    }




}
