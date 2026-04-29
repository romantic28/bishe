package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.StudentUsers;
import com.project.demo.service.StudentUsersService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


/**
 * 学生用户：(StudentUsers)表控制层
 *
 */
@RestController
@RequestMapping("/student_users")
public class StudentUsersController extends BaseController<StudentUsers, StudentUsersService> {

    /**
     * 学生用户对象
     */
    @Autowired
    public StudentUsersController(StudentUsersService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        StudentUsers student_users = new StudentUsers();
        student_users.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
        student_users.setStudent_number(paramMap.get("student_number")==null?null:String.valueOf(paramMap.get("student_number")));
        Map<String, String> mapstudent_number = new HashMap<>();
        mapstudent_number.put("student_number",String.valueOf(paramMap.get("student_number")));
        List liststudent_number = service.select(mapstudent_number, new HashMap<>()).getResultList();
        if (liststudent_number.size()>0){
            return error(30000, "字段学生学号内容不能重复");
        }
        student_users.setStudent_mobile_phone(paramMap.get("student_mobile_phone")==null?null:String.valueOf(paramMap.get("student_mobile_phone")));
        Map<String, String> mapstudent_mobile_phone = new HashMap<>();
        mapstudent_mobile_phone.put("student_mobile_phone",String.valueOf(paramMap.get("student_mobile_phone")));
        List liststudent_mobile_phone = service.select(mapstudent_mobile_phone, new HashMap<>()).getResultList();
        if (liststudent_mobile_phone.size()>0){
            return error(30000, "字段学生手机内容不能重复");
        }
        student_users.setUserId(paramMap.get("user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("user_id"))));
        student_users.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(student_users);
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        StudentUsers student_users = new StudentUsers();
        student_users.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
        student_users.setStudent_number(paramMap.get("student_number")==null?null:String.valueOf(paramMap.get("student_number")));
        student_users.setStudent_mobile_phone(paramMap.get("student_mobile_phone")==null?null:String.valueOf(paramMap.get("student_mobile_phone")));
        student_users.setUserId(paramMap.get("user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("user_id"))));
        this.setEntity(queryMap,configMap,student_users);
        return success(1);
    }

    /**
     * 根据 user_id 查询学生附加信息
     *
     * 兼容参数：userId / user_id / id
     */
    @GetMapping("/get_user_by_id")
    public Map<String,Object> getUserById(
            @RequestParam(value = "userId", required = false) Long userId,
            @RequestParam(value = "user_id", required = false) Long user_id,
            @RequestParam(value = "id", required = false) Long id
    ) {
        Long finalUserId = userId != null ? userId : (user_id != null ? user_id : id);
        if (finalUserId == null) {
            return error(30000, "缺少参数：userId/user_id/id");
        }

        Map<String,String> queryMap = new HashMap<>();
        queryMap.put("user_id", String.valueOf(finalUserId));

        // getObjByMap 返回 {"result": {"obj": <entity>}}
        Map<String,Object> responseMap = this.getObjByMap(queryMap);
        Object resultObj = responseMap.get("result");
        if (resultObj == null) {
            throw new RuntimeException("学生用户不存在，user_id=" + finalUserId);
        }

        Object entityObj = resultObj;
        if (resultObj instanceof Map) {
            Object obj = ((Map<?, ?>) resultObj).get("obj");
            if (obj != null) {
                entityObj = obj;
            }
        }

        StudentUsers student_users = JSON.parseObject(JSON.toJSONString(entityObj), StudentUsers.class);
        if (student_users == null || student_users.getStudent_users_id() == null) {
            throw new RuntimeException("学生用户不存在，user_id=" + finalUserId);
        }

        Map<String,Object> result = new HashMap<>();
        result.put("student_users", student_users);
        return result;
    }

}
