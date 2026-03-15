package com.project.demo.controller;

import com.project.demo.entity.MasterLectureHall;
import com.project.demo.service.MasterLectureHallService;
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
 * 名师讲堂：(MasterLectureHall)表控制层
 *
 */
@RestController
@RequestMapping("/master_lecture_hall")
public class MasterLectureHallController extends BaseController<MasterLectureHall, MasterLectureHallService> {

    /**
     * 名师讲堂对象
     */
    @Autowired
    public MasterLectureHallController(MasterLectureHallService service) {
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
        MasterLectureHall master_lecture_hall = new MasterLectureHall();
            master_lecture_hall.setTitle_name(paramMap.get("title_name")==null?null:String.valueOf(paramMap.get("title_name")));
                            master_lecture_hall.setName_of_instructor(paramMap.get("name_of_instructor")==null?null:String.valueOf(paramMap.get("name_of_instructor")));
                            master_lecture_hall.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                            master_lecture_hall.setVuser_ideo_content(paramMap.get("vuser_ideo_content")==null?null:String.valueOf(paramMap.get("vuser_ideo_content")));
                            if (paramMap.get("release_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("release_date" )))) {
            String timStr = String.valueOf(paramMap.get("release_date" ));
            master_lecture_hall.setRelease_date(parseToTimestamp(timStr));
        } else {
            master_lecture_hall.setRelease_date(null);
        }
                            master_lecture_hall.setIntroduction_of_lecture_hall(paramMap.get("introduction_of_lecture_hall")==null?null:String.valueOf(paramMap.get("introduction_of_lecture_hall")));
                        master_lecture_hall.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        master_lecture_hall.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        master_lecture_hall.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            master_lecture_hall.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(master_lecture_hall);
        System.out.println("名师讲堂新增成功");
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
        MasterLectureHall master_lecture_hall = new MasterLectureHall();
            master_lecture_hall.setTitle_name(paramMap.get("title_name")==null?null:String.valueOf(paramMap.get("title_name")));
                    master_lecture_hall.setName_of_instructor(paramMap.get("name_of_instructor")==null?null:String.valueOf(paramMap.get("name_of_instructor")));
                    master_lecture_hall.setCover_image(paramMap.get("cover_image")==null?null:String.valueOf(paramMap.get("cover_image")));
                    master_lecture_hall.setVuser_ideo_content(paramMap.get("vuser_ideo_content")==null?null:String.valueOf(paramMap.get("vuser_ideo_content")));
                    if (paramMap.get("release_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("release_date" )))) {
            String timStr = String.valueOf(paramMap.get("release_date" ));
            master_lecture_hall.setRelease_date(parseToTimestamp(timStr));
        } else {
            master_lecture_hall.setRelease_date(null);
        }
                    master_lecture_hall.setIntroduction_of_lecture_hall(paramMap.get("introduction_of_lecture_hall")==null?null:String.valueOf(paramMap.get("introduction_of_lecture_hall")));
                master_lecture_hall.setPraise_len(paramMap.get("praise_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("praise_len"))));
        master_lecture_hall.setCollect_len(paramMap.get("collect_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("collect_len"))));
        master_lecture_hall.setComment_len(paramMap.get("comment_len")==null?null:Integer.valueOf(String.valueOf(paramMap.get("comment_len"))));
            this.setEntity(queryMap,configMap,master_lecture_hall);
        System.out.println("名师讲堂修改成功");
        return success(1);
    }




}
