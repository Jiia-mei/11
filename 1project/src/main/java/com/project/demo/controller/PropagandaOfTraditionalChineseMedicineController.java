package com.project.demo.controller;

import com.project.demo.entity.PropagandaOfTraditionalChineseMedicine;
import com.project.demo.service.PropagandaOfTraditionalChineseMedicineService;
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
 * 中医宣传：(PropagandaOfTraditionalChineseMedicine)表控制层
 *
 */
@RestController
@RequestMapping("/propaganda_of_traditional_chinese_medicine")
public class PropagandaOfTraditionalChineseMedicineController extends BaseController<PropagandaOfTraditionalChineseMedicine, PropagandaOfTraditionalChineseMedicineService> {

    /**
     * 中医宣传对象
     */
    @Autowired
    public PropagandaOfTraditionalChineseMedicineController(PropagandaOfTraditionalChineseMedicineService service) {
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
        PropagandaOfTraditionalChineseMedicine propaganda_of_traditional_chinese_medicine = new PropagandaOfTraditionalChineseMedicine();
            propaganda_of_traditional_chinese_medicine.setTitle_name(paramMap.get("title_name")==null?null:String.valueOf(paramMap.get("title_name")));
                            propaganda_of_traditional_chinese_medicine.setType_of_traditional_chinese_medicine(paramMap.get("type_of_traditional_chinese_medicine")==null?null:String.valueOf(paramMap.get("type_of_traditional_chinese_medicine")));
                            propaganda_of_traditional_chinese_medicine.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                            propaganda_of_traditional_chinese_medicine.setPromotional_vuser_ideo(paramMap.get("promotional_vuser_ideo")==null?null:String.valueOf(paramMap.get("promotional_vuser_ideo")));
                            if (paramMap.get("release_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("release_date" )))) {
            String timStr = String.valueOf(paramMap.get("release_date" ));
            propaganda_of_traditional_chinese_medicine.setRelease_date(parseToTimestamp(timStr));
        } else {
            propaganda_of_traditional_chinese_medicine.setRelease_date(null);
        }
                            propaganda_of_traditional_chinese_medicine.setMain_contents(paramMap.get("main_contents")==null?null:String.valueOf(paramMap.get("main_contents")));
                        propaganda_of_traditional_chinese_medicine.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        propaganda_of_traditional_chinese_medicine.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        propaganda_of_traditional_chinese_medicine.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            propaganda_of_traditional_chinese_medicine.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(propaganda_of_traditional_chinese_medicine);
        System.out.println("中医宣传新增成功");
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
        PropagandaOfTraditionalChineseMedicine propaganda_of_traditional_chinese_medicine = new PropagandaOfTraditionalChineseMedicine();
            propaganda_of_traditional_chinese_medicine.setTitle_name(paramMap.get("title_name")==null?null:String.valueOf(paramMap.get("title_name")));
                    propaganda_of_traditional_chinese_medicine.setType_of_traditional_chinese_medicine(paramMap.get("type_of_traditional_chinese_medicine")==null?null:String.valueOf(paramMap.get("type_of_traditional_chinese_medicine")));
                    propaganda_of_traditional_chinese_medicine.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                    propaganda_of_traditional_chinese_medicine.setPromotional_vuser_ideo(paramMap.get("promotional_vuser_ideo")==null?null:String.valueOf(paramMap.get("promotional_vuser_ideo")));
                    if (paramMap.get("release_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("release_date" )))) {
            String timStr = String.valueOf(paramMap.get("release_date" ));
            propaganda_of_traditional_chinese_medicine.setRelease_date(parseToTimestamp(timStr));
        } else {
            propaganda_of_traditional_chinese_medicine.setRelease_date(null);
        }
                    propaganda_of_traditional_chinese_medicine.setMain_contents(paramMap.get("main_contents")==null?null:String.valueOf(paramMap.get("main_contents")));
                propaganda_of_traditional_chinese_medicine.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        propaganda_of_traditional_chinese_medicine.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        propaganda_of_traditional_chinese_medicine.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            this.setEntity(queryMap,configMap,propaganda_of_traditional_chinese_medicine);
        System.out.println("中医宣传修改成功");
        return success(1);
    }




}
