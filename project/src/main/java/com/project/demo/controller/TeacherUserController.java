package com.project.demo.controller;

import com.project.demo.entity.TeacherUser;
import com.project.demo.service.TeacherUserService;
import com.alibaba.fastjson.JSON;
import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


/**
 * 教师用户：(TeacherUser)表控制层
 */
@RestController
@RequestMapping("/teacher_user")
public class TeacherUserController extends BaseController<TeacherUser, TeacherUserService> {

    @Autowired
    public TeacherUserController(TeacherUserService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String, Object> paramMap = service.readBody(request.getReader());
        TeacherUser teacher_user = new TeacherUser();
        teacher_user.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
        teacher_user.setTeachers_work_number(paramMap.get("teachers_work_number") == null ? null : String.valueOf(paramMap.get("teachers_work_number")));
        Map<String, String> mapteachers_work_number = new HashMap<>();
        mapteachers_work_number.put("teachers_work_number", String.valueOf(paramMap.get("teachers_work_number")));
        List<?> listteachers_work_number = service.select(mapteachers_work_number, new HashMap<>()).getResultList();
        if (listteachers_work_number.size() > 0) {
            return error(30000, "字段教师工号内容不能重复");
        }
        teacher_user.setTeachers_mobile_phone(paramMap.get("teachers_mobile_phone") == null ? null : String.valueOf(paramMap.get("teachers_mobile_phone")));
        Map<String, String> mapteachers_mobile_phone = new HashMap<>();
        mapteachers_mobile_phone.put("teachers_mobile_phone", String.valueOf(paramMap.get("teachers_mobile_phone")));
        List<?> listteachers_mobile_phone = service.select(mapteachers_mobile_phone, new HashMap<>()).getResultList();
        if (listteachers_mobile_phone.size() > 0) {
            return error(30000, "字段教师手机内容不能重复");
        }
        teacher_user.setTeacher_qualification(paramMap.get("teacher_qualification") == null ? null : String.valueOf(paramMap.get("teacher_qualification")));
        teacher_user.setExamine_state(paramMap.get("examine_state") == null ? null : String.valueOf(paramMap.get("examine_state")));
        teacher_user.setUserId(paramMap.get("user_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("user_id"))));
        teacher_user.setCreate_by(paramMap.get("create_by") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(teacher_user);
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        Map<String, Object> paramMap = service.readBody(request.getReader());
        TeacherUser teacher_user = new TeacherUser();
        teacher_user.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
        teacher_user.setTeachers_work_number(paramMap.get("teachers_work_number") == null ? null : String.valueOf(paramMap.get("teachers_work_number")));
        teacher_user.setTeachers_mobile_phone(paramMap.get("teachers_mobile_phone") == null ? null : String.valueOf(paramMap.get("teachers_mobile_phone")));
        teacher_user.setTeacher_qualification(paramMap.get("teacher_qualification") == null ? null : String.valueOf(paramMap.get("teacher_qualification")));
        teacher_user.setExamine_state(paramMap.get("examine_state") == null ? null : String.valueOf(paramMap.get("examine_state")));
        teacher_user.setUserId(paramMap.get("user_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("user_id"))));
        this.setEntity(queryMap, configMap, teacher_user);
        return success(1);
    }

    /**
     * 修改审核状态
     */
    @Transactional
    @GetMapping("/update_examine_state")
    public String updateExamineState(Long id, String newState) {
        if (!newState.equals("未审核") && !newState.equals("已通过") && !newState.equals("未通过")) {
            return "非法的审核状态";
        }
        Map<String, String> queryMap = new HashMap<>();
        queryMap.put("id", String.valueOf(id));
        TeacherUser teacher_user = service.findOne(queryMap);
        if (teacher_user != null) {
            teacher_user.setExamine_state(newState);
            try {
                this.setEntity(queryMap, new HashMap<>(), teacher_user);
            } catch (IOException e) {
                return "审核失败：" + e.getMessage();
            }
            return "审核成功";
        } else {
            return "审核失败：记录不存在";
        }
    }

    /**
     * 根据 user_id 查询教师用户信息
     *
     * 修复说明：
     *  1. getObjByMap 返回结构为 {"result": {"obj": TeacherUser实体}}
     *     需先取 result -> obj 再转换，而非直接转换整个 Map
     *  2. 原实体类有双 @Id 导致 JPA 映射失败，字段全为 null（已修复）
     *
     * @param userId 用户ID（对应 teacher_user 表的 user_id 字段）
     */
    @GetMapping("/get_user_by_id")
    public Map<String, Object> getUserById(@RequestParam Long userId) {
        Map<String, String> queryMap = new HashMap<>();
        queryMap.put("user_id", String.valueOf(userId));

        // getObjByMap 返回 {"result": {"obj": <entity>}}
        Map<String, Object> responseMap = this.getObjByMap(queryMap);
        Object resultObj = responseMap.get("result");
        if (resultObj == null) {
            throw new RuntimeException("教师用户不存在，user_id=" + userId);
        }

        // BaseController.success 对单条结果的包装结构：result -> obj -> entity
        Object entityObj = resultObj;
        if (resultObj instanceof Map) {
            Object obj = ((Map<?, ?>) resultObj).get("obj");
            if (obj != null) {
                entityObj = obj;
            }
        }

        TeacherUser teacherUser = JSON.parseObject(JSON.toJSONString(entityObj), TeacherUser.class);
        if (teacherUser == null || teacherUser.getTeacher_user_id() == null) {
            throw new RuntimeException("教师用户不存在，user_id=" + userId);
        }

        Map<String, Object> result = new HashMap<>();
        result.put("teacher_user", teacherUser);
        return result;
    }
}
