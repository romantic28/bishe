package com.project.demo.controller;

import com.project.demo.entity.AccessToken;
import com.project.demo.entity.CourseSelectionInformation;
import com.project.demo.entity.StudentUsers;
import com.project.demo.service.AccessTokenService;
import com.project.demo.service.CourseSelectionInformationService;
import com.project.demo.service.StudentUsersService;
import com.project.demo.controller.base.BaseController;
import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 选课信息：(CourseSelectionInformation)表控制层
 */
@RestController
@RequestMapping("/course_selection_information")
public class CourseSelectionInformationController extends BaseController<CourseSelectionInformation, CourseSelectionInformationService> {

    @Autowired
    private AccessTokenService accessTokenService;

    @Autowired
    private StudentUsersService studentUsersService;

    @Autowired
    public CourseSelectionInformationController(CourseSelectionInformationService service) {
        setService(service);
    }

    /**
     * 学生「我的选课」等与试卷侧一致：按 token 解析的 student_users_id 过滤，避免前端误用 source_user_id / user_id 导致列表为空。
     */
    @Override
    @RequestMapping("/get_list")
    public Map<String, Object> getList(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        applyStudentUsersQueryScope(queryMap, request);
        Map<String, Object> map = service.selectToPage(queryMap, configMap);
        return success(map);
    }

    @Override
    @RequestMapping("/get_obj")
    public Map<String, Object> obj(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        applyStudentUsersQueryScope(queryMap, request);
        Query select = service.select(queryMap, configMap);
        List<?> resultList = select.getResultList();
        if (resultList.size() > 0) {
            JSONObject jsonObject = new JSONObject();
            jsonObject.put("obj", resultList.get(0));
            return success(jsonObject);
        }
        return success(null);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String, Object> paramMap = service.readBody(request.getReader());
        CourseSelectionInformation course_selection_information = new CourseSelectionInformation();
        course_selection_information.setCourse_number(paramMap.get("course_number") == null ? null : String.valueOf(paramMap.get("course_number")));
        course_selection_information.setCourse_name(paramMap.get("course_name") == null ? null : String.valueOf(paramMap.get("course_name")));
        course_selection_information.setCourse_category(paramMap.get("course_category") == null ? null : String.valueOf(paramMap.get("course_category")));
        course_selection_information.setTeacher_user(paramMap.get("teacher_user") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
        course_selection_information.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
        course_selection_information.setStudent_users(paramMap.get("student_users") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
        course_selection_information.setStudent_name(paramMap.get("student_name") == null ? null : String.valueOf(paramMap.get("student_name")));
        course_selection_information.setNumber_of_elective_courses(paramMap.get("number_of_elective_courses") == null ? null : String.valueOf(paramMap.get("number_of_elective_courses")));
        if (course_selection_information.getNumber_of_elective_courses() == null || course_selection_information.getNumber_of_elective_courses().trim().isEmpty()) {
            throw new IllegalArgumentException("选课人数不能为空");
        }
        course_selection_information.setCourse_selection_description(paramMap.get("course_selection_description") == null ? null : String.valueOf(paramMap.get("course_selection_description")));
        course_selection_information.setExamine_state(paramMap.get("examine_state") == null ? null : String.valueOf(paramMap.get("examine_state")));
        course_selection_information.setExamine_reply(paramMap.get("examine_reply") == null ? null : String.valueOf(paramMap.get("examine_reply")));
        course_selection_information.setLecture_record_limit_times(paramMap.get("lecture_record_limit_times") == null ? null : String.valueOf(paramMap.get("lecture_record_limit_times")));
        course_selection_information.setTeaching_resources_limit_times(paramMap.get("teaching_resources_limit_times") == null ? null : String.valueOf(paramMap.get("teaching_resources_limit_times")));
        course_selection_information.setExtra(paramMap.get("extra") == null ? null : String.valueOf(paramMap.get("extra")));
        course_selection_information.setSource_table(paramMap.get("source_table") == null ? null : String.valueOf(paramMap.get("source_table")));
        course_selection_information.setSource_id(paramMap.get("source_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        course_selection_information.setSource_user_id(paramMap.get("source_user_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
        course_selection_information.setCreate_by(paramMap.get("create_by") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("create_by"))));

        fillSourceIdFromCourseInformationId(paramMap, course_selection_information);
        applySessionStudent(course_selection_information, request);

        this.addEntity(course_selection_information);
        System.out.println("选课信息新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        Map<String, Object> paramMap = service.readBody(request.getReader());
        CourseSelectionInformation course_selection_information = new CourseSelectionInformation();
        course_selection_information.setCourse_number(paramMap.get("course_number") == null ? null : String.valueOf(paramMap.get("course_number")));
        course_selection_information.setCourse_name(paramMap.get("course_name") == null ? null : String.valueOf(paramMap.get("course_name")));
        course_selection_information.setCourse_category(paramMap.get("course_category") == null ? null : String.valueOf(paramMap.get("course_category")));
        course_selection_information.setTeacher_user(paramMap.get("teacher_user") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
        course_selection_information.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
        course_selection_information.setStudent_users(paramMap.get("student_users") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
        course_selection_information.setStudent_name(paramMap.get("student_name") == null ? null : String.valueOf(paramMap.get("student_name")));
        course_selection_information.setNumber_of_elective_courses(paramMap.get("number_of_elective_courses") == null ? null : String.valueOf(paramMap.get("number_of_elective_courses")));
        course_selection_information.setCourse_selection_description(paramMap.get("course_selection_description") == null ? null : String.valueOf(paramMap.get("course_selection_description")));
        course_selection_information.setExamine_state(paramMap.get("examine_state") == null ? null : String.valueOf(paramMap.get("examine_state")));
        course_selection_information.setExamine_reply(paramMap.get("examine_reply") == null ? null : String.valueOf(paramMap.get("examine_reply")));
        course_selection_information.setLecture_record_limit_times(paramMap.get("lecture_record_limit_times") == null ? null : String.valueOf(paramMap.get("lecture_record_limit_times")));
        course_selection_information.setTeaching_resources_limit_times(paramMap.get("teaching_resources_limit_times") == null ? null : String.valueOf(paramMap.get("teaching_resources_limit_times")));
        course_selection_information.setSource_table(paramMap.get("source_table") == null ? null : String.valueOf(paramMap.get("source_table")));
        course_selection_information.setSource_id(paramMap.get("source_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        course_selection_information.setSource_user_id(paramMap.get("source_user_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));

        fillSourceIdFromCourseInformationId(paramMap, course_selection_information);
        applySessionStudent(course_selection_information, request);

        this.setEntity(queryMap, configMap, course_selection_information);
        System.out.println("选课信息修改成功");
        return success(1);
    }

    /**
     * 学生端登录后提交选课：以 token 为准写入 student_users、student_name，避免前端漏传或传 0 导致在线测试列表为空。
     * 非学生 token（如教师未关联 student_users）时不覆盖，保留请求体或空值。
     */
    private void applySessionStudent(CourseSelectionInformation row, HttpServletRequest request) {
        StudentUsers su = resolveCurrentStudentUsers(request);
        if (su == null) {
            return;
        }
        if (su.getStudent_users_id() != null) {
            row.setStudent_users(su.getStudent_users_id());
        }
        if (su.getStudent_name() != null && !su.getStudent_name().trim().isEmpty()) {
            row.setStudent_name(su.getStudent_name().trim());
        }
    }

    private StudentUsers resolveCurrentStudentUsers(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        if (token == null || token.trim().isEmpty()) {
            return null;
        }
        Map<String, String> tokenQuery = new HashMap<>();
        tokenQuery.put("token", token.trim());
        AccessToken accessToken = accessTokenService.findOne(tokenQuery);
        if (accessToken == null || accessToken.getUser_id() == null) {
            return null;
        }
        Map<String, String> studentQuery = new HashMap<>();
        studentQuery.put("user_id", String.valueOf(accessToken.getUser_id()));
        return studentUsersService.findOne(studentQuery);
    }

    /** 当前请求为已登录学生时，强制 WHERE student_users = 当前学生主键（与 subject_exam 筛选一致）。 */
    private void applyStudentUsersQueryScope(Map<String, String> queryMap, HttpServletRequest request) {
        StudentUsers su = resolveCurrentStudentUsers(request);
        if (su != null && su.getStudent_users_id() != null) {
            queryMap.put("student_users", String.valueOf(su.getStudent_users_id()));
        }
    }

    /**
     * 前端常带 course_information_id；若未传 source_id，则补全以便与试卷 course_information_id 关联。
     */
    private void fillSourceIdFromCourseInformationId(Map<String, Object> paramMap, CourseSelectionInformation row) {
        if (row.getSource_id() != null && row.getSource_id() > 0) {
            return;
        }
        Object cid = paramMap.get("course_information_id");
        if (cid == null) {
            return;
        }
        try {
            int id = Integer.parseInt(String.valueOf(cid));
            if (id > 0) {
                row.setSource_id(id);
                if (row.getSource_table() == null || row.getSource_table().trim().isEmpty()) {
                    row.setSource_table("course_information");
                }
            }
        } catch (NumberFormatException ignored) {
            // ignore
        }
    }

    /**
     * 修改审核状态
     */
    @Transactional
    @GetMapping("/update_examine_state")
    public String updateExamineState(Long id, String newState) throws IOException {
        if (!newState.equals("未审核") && !newState.equals("已通过") && !newState.equals("未通过")) {
            return "非法的审核状态";
        }

        Map<String, String> queryMap = new HashMap<>();
        queryMap.put("id", String.valueOf(id));
        CourseSelectionInformation course_selection_information = service.findOne(queryMap);

        if (course_selection_information != null) {
            course_selection_information.setExamine_state(newState);
            this.setEntity(queryMap, new HashMap<>(), course_selection_information);

            return "审核成功";
        } else {
            return "审核失败：记录不存在";
        }
    }
}
