package com.project.demo.controller;

import com.project.demo.entity.EnrollmentInformation;
import com.project.demo.service.EnrollmentInformationService;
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
 * 报名信息：(EnrollmentInformation)表控制层
 *
 */
@RestController
@RequestMapping("/enrollment_information")
public class EnrollmentInformationController extends BaseController<EnrollmentInformation, EnrollmentInformationService> {

    /**
     * 报名信息对象
     */
    @Autowired
    public EnrollmentInformationController(EnrollmentInformationService service) {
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
        EnrollmentInformation enrollment_information = new EnrollmentInformation();
            enrollment_information.setActivity_name(paramMap.get("activity_name")==null?null:String.valueOf(paramMap.get("activity_name")));
                            enrollment_information.setActivity_type(paramMap.get("activity_type")==null?null:String.valueOf(paramMap.get("activity_type")));
                            enrollment_information.setActivity_time(paramMap.get("activity_time")==null?null:String.valueOf(paramMap.get("activity_time")));
                            enrollment_information.setActivity_location(paramMap.get("activity_location")==null?null:String.valueOf(paramMap.get("activity_location")));
                            enrollment_information.setOrdinary_user(paramMap.get("ordinary_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("ordinary_user"))));
                            enrollment_information.setUser_name(paramMap.get("user_name")==null?null:String.valueOf(paramMap.get("user_name")));
                            if (paramMap.get("registration_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("registration_date" )))) {
            String timStr = String.valueOf(paramMap.get("registration_date" ));
            enrollment_information.setRegistration_date(parseToTimestamp(timStr));
        } else {
            enrollment_information.setRegistration_date(null);
        }
                            enrollment_information.setRegistration_remarks(paramMap.get("registration_remarks")==null?null:String.valueOf(paramMap.get("registration_remarks")));
                        enrollment_information.setExamine_state(paramMap.get("examine_state")==null?null:String.valueOf(paramMap.get("examine_state")));
        enrollment_information.setExamine_reply(paramMap.get("examine_reply")==null?null:String.valueOf(paramMap.get("examine_reply")));
            enrollment_information.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        enrollment_information.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        enrollment_information.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
            enrollment_information.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(enrollment_information);
        System.out.println("报名信息新增成功");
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
        EnrollmentInformation enrollment_information = new EnrollmentInformation();
            enrollment_information.setActivity_name(paramMap.get("activity_name")==null?null:String.valueOf(paramMap.get("activity_name")));
                    enrollment_information.setActivity_type(paramMap.get("activity_type")==null?null:String.valueOf(paramMap.get("activity_type")));
                    enrollment_information.setActivity_time(paramMap.get("activity_time")==null?null:String.valueOf(paramMap.get("activity_time")));
                    enrollment_information.setActivity_location(paramMap.get("activity_location")==null?null:String.valueOf(paramMap.get("activity_location")));
                    enrollment_information.setOrdinary_user(paramMap.get("ordinary_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("ordinary_user"))));
                    enrollment_information.setUser_name(paramMap.get("user_name")==null?null:String.valueOf(paramMap.get("user_name")));
                    if (paramMap.get("registration_date" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("registration_date" )))) {
            String timStr = String.valueOf(paramMap.get("registration_date" ));
            enrollment_information.setRegistration_date(parseToTimestamp(timStr));
        } else {
            enrollment_information.setRegistration_date(null);
        }
                    enrollment_information.setRegistration_remarks(paramMap.get("registration_remarks")==null?null:String.valueOf(paramMap.get("registration_remarks")));
                enrollment_information.setExamine_state(paramMap.get("examine_state")==null?null:String.valueOf(paramMap.get("examine_state")));
        enrollment_information.setExamine_reply(paramMap.get("examine_reply")==null?null:String.valueOf(paramMap.get("examine_reply")));
            enrollment_information.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        enrollment_information.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        enrollment_information.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
            this.setEntity(queryMap,configMap,enrollment_information);
        System.out.println("报名信息修改成功");
        return success(1);
    }




    /**
     * 修改审核状态
     *
     * @param id          要修改的记录ID
     * @param newState    新的审核状态
     * @return 提示信息：审核成功/失败
     */
    @Transactional
    @GetMapping("/update_examine_state")
    public String updateExamineState(Long id, String newState) throws IOException {
        // 检查传入的状态是否合法
        if (!newState.equals("未审核") && !newState.equals("已通过") && !newState.equals("未通过")) {
            return "非法的审核状态";
        }

        Map<String,String> queryMap = new HashMap<>();
        queryMap.put("id",String.valueOf(id));
        // 根据ID查找记录
        EnrollmentInformation enrollment_information = service.findOne(queryMap);

        if (enrollment_information!=null) {
            // 更新审核状态
            enrollment_information.setExamine_state(newState);
            this.setEntity(queryMap,new HashMap<>(),enrollment_information);

            return "审核成功";
        } else {
            return "审核失败：记录不存在";
        }
    }
}
