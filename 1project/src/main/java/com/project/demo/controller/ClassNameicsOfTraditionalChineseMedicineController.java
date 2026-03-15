package com.project.demo.controller;

import com.project.demo.entity.ClassNameicsOfTraditionalChineseMedicine;
import com.project.demo.service.ClassNameicsOfTraditionalChineseMedicineService;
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
 * 中医典籍：(ClassNameicsOfTraditionalChineseMedicine)表控制层
 *
 */
@RestController
@RequestMapping("/class_nameics_of_traditional_chinese_medicine")
public class ClassNameicsOfTraditionalChineseMedicineController extends BaseController<ClassNameicsOfTraditionalChineseMedicine, ClassNameicsOfTraditionalChineseMedicineService> {

    /**
     * 中医典籍对象
     */
    @Autowired
    public ClassNameicsOfTraditionalChineseMedicineController(ClassNameicsOfTraditionalChineseMedicineService service) {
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
        ClassNameicsOfTraditionalChineseMedicine class_nameics_of_traditional_chinese_medicine = new ClassNameicsOfTraditionalChineseMedicine();
            class_nameics_of_traditional_chinese_medicine.setName_of_class_nameics(paramMap.get("name_of_class_nameics")==null?null:String.valueOf(paramMap.get("name_of_class_nameics")));
                            class_nameics_of_traditional_chinese_medicine.setClass_nameification_of_class_nameical_books(paramMap.get("class_nameification_of_class_nameical_books")==null?null:String.valueOf(paramMap.get("class_nameification_of_class_nameical_books")));
                            class_nameics_of_traditional_chinese_medicine.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                            class_nameics_of_traditional_chinese_medicine.setAnnexes_of_class_nameical_books(paramMap.get("annexes_of_class_nameical_books")==null?null:String.valueOf(paramMap.get("annexes_of_class_nameical_books")));
                            class_nameics_of_traditional_chinese_medicine.setBook_author(paramMap.get("book_author")==null?null:String.valueOf(paramMap.get("book_author")));
                            class_nameics_of_traditional_chinese_medicine.setBook_age(paramMap.get("book_age")==null?null:String.valueOf(paramMap.get("book_age")));
                            class_nameics_of_traditional_chinese_medicine.setMain_contents(paramMap.get("main_contents")==null?null:String.valueOf(paramMap.get("main_contents")));
                            class_nameics_of_traditional_chinese_medicine.setAcademic_value(paramMap.get("academic_value")==null?null:String.valueOf(paramMap.get("academic_value")));
                        class_nameics_of_traditional_chinese_medicine.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        class_nameics_of_traditional_chinese_medicine.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        class_nameics_of_traditional_chinese_medicine.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            class_nameics_of_traditional_chinese_medicine.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(class_nameics_of_traditional_chinese_medicine);
        System.out.println("中医典籍新增成功");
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
        ClassNameicsOfTraditionalChineseMedicine class_nameics_of_traditional_chinese_medicine = new ClassNameicsOfTraditionalChineseMedicine();
            class_nameics_of_traditional_chinese_medicine.setName_of_class_nameics(paramMap.get("name_of_class_nameics")==null?null:String.valueOf(paramMap.get("name_of_class_nameics")));
                    class_nameics_of_traditional_chinese_medicine.setClass_nameification_of_class_nameical_books(paramMap.get("class_nameification_of_class_nameical_books")==null?null:String.valueOf(paramMap.get("class_nameification_of_class_nameical_books")));
                    class_nameics_of_traditional_chinese_medicine.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                    class_nameics_of_traditional_chinese_medicine.setAnnexes_of_class_nameical_books(paramMap.get("annexes_of_class_nameical_books")==null?null:String.valueOf(paramMap.get("annexes_of_class_nameical_books")));
                    class_nameics_of_traditional_chinese_medicine.setBook_author(paramMap.get("book_author")==null?null:String.valueOf(paramMap.get("book_author")));
                    class_nameics_of_traditional_chinese_medicine.setBook_age(paramMap.get("book_age")==null?null:String.valueOf(paramMap.get("book_age")));
                    class_nameics_of_traditional_chinese_medicine.setMain_contents(paramMap.get("main_contents")==null?null:String.valueOf(paramMap.get("main_contents")));
                    class_nameics_of_traditional_chinese_medicine.setAcademic_value(paramMap.get("academic_value")==null?null:String.valueOf(paramMap.get("academic_value")));
                class_nameics_of_traditional_chinese_medicine.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        class_nameics_of_traditional_chinese_medicine.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        class_nameics_of_traditional_chinese_medicine.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            this.setEntity(queryMap,configMap,class_nameics_of_traditional_chinese_medicine);
        System.out.println("中医典籍修改成功");
        return success(1);
    }




}
