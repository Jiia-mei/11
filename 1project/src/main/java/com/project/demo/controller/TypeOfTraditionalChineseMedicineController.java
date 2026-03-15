package com.project.demo.controller;

import com.project.demo.entity.TypeOfTraditionalChineseMedicine;
import com.project.demo.service.TypeOfTraditionalChineseMedicineService;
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
 * 中医类型：(TypeOfTraditionalChineseMedicine)表控制层
 *
 */
@RestController
@RequestMapping("/type_of_traditional_chinese_medicine")
public class TypeOfTraditionalChineseMedicineController extends BaseController<TypeOfTraditionalChineseMedicine, TypeOfTraditionalChineseMedicineService> {

    /**
     * 中医类型对象
     */
    @Autowired
    public TypeOfTraditionalChineseMedicineController(TypeOfTraditionalChineseMedicineService service) {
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
        TypeOfTraditionalChineseMedicine type_of_traditional_chinese_medicine = new TypeOfTraditionalChineseMedicine();
            type_of_traditional_chinese_medicine.setType_of_traditional_chinese_medicine(paramMap.get("type_of_traditional_chinese_medicine")==null?null:String.valueOf(paramMap.get("type_of_traditional_chinese_medicine")));
                            type_of_traditional_chinese_medicine.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(type_of_traditional_chinese_medicine);
        System.out.println("中医类型新增成功");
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
        TypeOfTraditionalChineseMedicine type_of_traditional_chinese_medicine = new TypeOfTraditionalChineseMedicine();
            type_of_traditional_chinese_medicine.setType_of_traditional_chinese_medicine(paramMap.get("type_of_traditional_chinese_medicine")==null?null:String.valueOf(paramMap.get("type_of_traditional_chinese_medicine")));
                    this.setEntity(queryMap,configMap,type_of_traditional_chinese_medicine);
        System.out.println("中医类型修改成功");
        return success(1);
    }




}
