package com.project.demo.controller;

import com.project.demo.entity.OrdinaryUser;
import com.project.demo.service.OrdinaryUserService;
import com.alibaba.fastjson.JSON;
import com.project.demo.entity.User;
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
 * 普通用户：(OrdinaryUser)表控制层
 *
 */
@RestController
@RequestMapping("/ordinary_user")
public class OrdinaryUserController extends BaseController<OrdinaryUser, OrdinaryUserService> {

    /**
     * 普通用户对象
     */
    @Autowired
    public OrdinaryUserController(OrdinaryUserService service) {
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
        OrdinaryUser ordinary_user = new OrdinaryUser();
            ordinary_user.setUser_name(paramMap.get("user_name")==null?null:String.valueOf(paramMap.get("user_name")));
                            ordinary_user.setUser_age(paramMap.get("user_age")==null?null:String.valueOf(paramMap.get("user_age")));
                            ordinary_user.setUser_gender(paramMap.get("user_gender")==null?null:String.valueOf(paramMap.get("user_gender")));
                        ordinary_user.setUserId(paramMap.get("user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("user_id"))));
            ordinary_user.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(ordinary_user);
        System.out.println("普通用户新增成功");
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
        OrdinaryUser ordinary_user = new OrdinaryUser();
            ordinary_user.setUser_name(paramMap.get("user_name")==null?null:String.valueOf(paramMap.get("user_name")));
                    ordinary_user.setUser_age(paramMap.get("user_age")==null?null:String.valueOf(paramMap.get("user_age")));
                    ordinary_user.setUser_gender(paramMap.get("user_gender")==null?null:String.valueOf(paramMap.get("user_gender")));
                ordinary_user.setUserId(paramMap.get("user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("user_id"))));
            this.setEntity(queryMap,configMap,ordinary_user);
        System.out.println("普通用户修改成功");
        return success(1);
    }




    /**
     * 根据 user_id 查询用户及其附加表信息
     *
     * @param userId 用户ID
     * @return 包含用户信息和附加信息的对象
     */
    @GetMapping("/get_user_by_id")
    public Map<String,Object> getUserById(Long userId) {
        Map<String,String> queryMap = new HashMap<>();
        queryMap.put("user_id",String.valueOf(userId));
        // 查询用户基本信息
        Map<String,Object> registeredMap = this.getObjByMap(queryMap);
        OrdinaryUser ordinary_user = JSON.parseObject(JSON.toJSONString(registeredMap),OrdinaryUser.class);

        if (ordinary_user != null) {
            // 查询用户附加信息
            Map<String,Object> userMap = this.getObjByMap(queryMap);
            User user = JSON.parseObject(JSON.toJSONString(userMap),User.class);

            Map<String,Object> result = new HashMap<>();
            result.put("user",user);
            result.put("ordinary_user",ordinary_user);
            return result;
        } else {
            throw new RuntimeException("普通用户不存在}");
        }
    }
}
