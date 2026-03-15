package com.project.demo.controller;

import com.project.demo.entity.CourseType;
import com.project.demo.service.CourseTypeService;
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
 * 课程类型：(CourseType)表控制层
 *
 */
@RestController
@RequestMapping("/course_type")
public class CourseTypeController extends BaseController<CourseType, CourseTypeService> {

    /**
     * 课程类型对象
     */
    @Autowired
    public CourseTypeController(CourseTypeService service) {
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
        CourseType course_type = new CourseType();
            course_type.setCourse_type(paramMap.get("course_type")==null?null:String.valueOf(paramMap.get("course_type")));
                            course_type.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(course_type);
        System.out.println("课程类型新增成功");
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
        CourseType course_type = new CourseType();
            course_type.setCourse_type(paramMap.get("course_type")==null?null:String.valueOf(paramMap.get("course_type")));
                    this.setEntity(queryMap,configMap,course_type);
        System.out.println("课程类型修改成功");
        return success(1);
    }




}
