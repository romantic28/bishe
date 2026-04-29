package com.project.demo.controller;

import com.project.demo.constant.FindConfig;
import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.AccessToken;
import com.project.demo.entity.CourseSelectionInformation;
import com.project.demo.entity.CourseWork;
import com.project.demo.entity.StudentUsers;
import com.project.demo.entity.TeacherUser;
import com.project.demo.service.AccessTokenService;
import com.project.demo.service.CourseSelectionInformationService;
import com.project.demo.service.CourseWorkService;
import com.project.demo.service.StudentUsersService;
import com.project.demo.service.TeacherUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;


/**
 * 课程作业：(CourseWork)表控制层
 *
 */
@RestController
@RequestMapping("/course_work")
public class CourseWorkController extends BaseController<CourseWork, CourseWorkService> {

    @Autowired
    private TeacherUserService teacherUserService;

    @Autowired
    private AccessTokenService accessTokenService;

    @Autowired
    private StudentUsersService studentUsersService;

    @Autowired
    private CourseSelectionInformationService courseSelectionInformationService;

    /**
     * 课程作业对象
     */
    @Autowired
    public CourseWorkController(CourseWorkService service) {
        setService(service);
    }

    @Override
    @RequestMapping("/get_list")
    public Map<String, Object> getList(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        applyCurrentStudentCourseFilter(configMap, request);
        Map<String, Object> map = service.selectToPage(queryMap, configMap);
        return success(map);
    }

    @Override
    @RequestMapping("/get_obj")
    public Map<String, Object> obj(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        applyCurrentStudentCourseFilter(configMap, request);
        Query select = service.select(queryMap, configMap);
        List<?> resultList = select.getResultList();
        if (resultList.size() > 0) {
            Map<String, Object> map = new HashMap<>();
            map.put("obj", resultList.get(0));
            return success(map);
        }
        return success(null);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String, Object> paramMap = service.readBody(request.getReader());
        CourseWork courseWork = new CourseWork();
        courseWork.setCourse_number(paramMap.get("course_number") == null ? null : String.valueOf(paramMap.get("course_number")));
        courseWork.setCourse_name(paramMap.get("course_name") == null ? null : String.valueOf(paramMap.get("course_name")));
        courseWork.setCourse_category(paramMap.get("course_category") == null ? null : String.valueOf(paramMap.get("course_category")));

        String token = request.getHeader("x-auth-token");
        if (token != null && !token.isEmpty()) {
            Map<String, String> tokenQuery = new HashMap<>();
            tokenQuery.put("token", token);
            AccessToken accessToken = accessTokenService.findOne(tokenQuery);
            if (accessToken != null && accessToken.getUser_id() != null) {
                Map<String, String> teacherQuery = new HashMap<>();
                teacherQuery.put("user_id", String.valueOf(accessToken.getUser_id()));
                TeacherUser teacherUser = teacherUserService.findOne(teacherQuery);
                if (teacherUser != null) {
                    courseWork.setTeacher_user(teacherUser.getTeacher_user_id());
                    courseWork.setTeachers_name(teacherUser.getTeachers_name());
                } else {
                    courseWork.setTeacher_user(paramMap.get("teacher_user") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    courseWork.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
                }
            } else {
                courseWork.setTeacher_user(paramMap.get("teacher_user") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                courseWork.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
            }
        } else {
            courseWork.setTeacher_user(paramMap.get("teacher_user") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
            courseWork.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
        }

        courseWork.setStudent_users(paramMap.get("student_users") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
        courseWork.setStudent_name(paramMap.get("student_name") == null ? null : String.valueOf(paramMap.get("student_name")));
        courseWork.setArrangement_no(paramMap.get("arrangement_no") == null ? null : String.valueOf(paramMap.get("arrangement_no")));
        courseWork.setJob_title(paramMap.get("job_title") == null ? null : String.valueOf(paramMap.get("job_title")));
        courseWork.setDeadline_for_submission(paramMap.get("deadline_for_submission") == null ? null : String.valueOf(paramMap.get("deadline_for_submission")));
        courseWork.setJob_requirements(paramMap.get("job_requirements") == null ? null : String.valueOf(paramMap.get("job_requirements")));
        courseWork.setScoring_criteria(paramMap.get("scoring_criteria") == null ? null : String.valueOf(paramMap.get("scoring_criteria")));
        courseWork.setJob_submission_rate(paramMap.get("job_submission_rate") == null ? null : Double.valueOf(String.valueOf(paramMap.get("job_submission_rate"))));
        courseWork.setCourse_information_id(paramMap.get("course_information_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("course_information_id"))));
        courseWork.setStudent_homework_limit_times(paramMap.get("student_homework_limit_times") == null ? null : String.valueOf(paramMap.get("student_homework_limit_times")));
        courseWork.setExtra(paramMap.get("extra") == null ? null : String.valueOf(paramMap.get("extra")));
        courseWork.setSource_table(paramMap.get("source_table") == null ? null : String.valueOf(paramMap.get("source_table")));
        courseWork.setCreate_by(paramMap.get("create_by") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(courseWork);
        System.out.println("课程作业新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String, String> queryMap = service.readQuery(request);
        Map<String, String> configMap = service.readConfig(request);
        Map<String, Object> paramMap = service.readBody(request.getReader());
        CourseWork courseWork = new CourseWork();
        courseWork.setCourse_number(paramMap.get("course_number") == null ? null : String.valueOf(paramMap.get("course_number")));
        courseWork.setCourse_name(paramMap.get("course_name") == null ? null : String.valueOf(paramMap.get("course_name")));
        courseWork.setCourse_category(paramMap.get("course_category") == null ? null : String.valueOf(paramMap.get("course_category")));
        courseWork.setTeacher_user(paramMap.get("teacher_user") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
        courseWork.setTeachers_name(paramMap.get("teachers_name") == null ? null : String.valueOf(paramMap.get("teachers_name")));
        courseWork.setStudent_users(paramMap.get("student_users") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
        courseWork.setStudent_name(paramMap.get("student_name") == null ? null : String.valueOf(paramMap.get("student_name")));
        courseWork.setArrangement_no(paramMap.get("arrangement_no") == null ? null : String.valueOf(paramMap.get("arrangement_no")));
        courseWork.setJob_title(paramMap.get("job_title") == null ? null : String.valueOf(paramMap.get("job_title")));
        courseWork.setDeadline_for_submission(paramMap.get("deadline_for_submission") == null ? null : String.valueOf(paramMap.get("deadline_for_submission")));
        courseWork.setJob_requirements(paramMap.get("job_requirements") == null ? null : String.valueOf(paramMap.get("job_requirements")));
        courseWork.setScoring_criteria(paramMap.get("scoring_criteria") == null ? null : String.valueOf(paramMap.get("scoring_criteria")));
        courseWork.setJob_submission_rate(paramMap.get("job_submission_rate") == null ? null : Double.valueOf(String.valueOf(paramMap.get("job_submission_rate"))));
        courseWork.setCourse_information_id(paramMap.get("course_information_id") == null ? null : Integer.valueOf(String.valueOf(paramMap.get("course_information_id"))));
        courseWork.setStudent_homework_limit_times(paramMap.get("student_homework_limit_times") == null ? null : String.valueOf(paramMap.get("student_homework_limit_times")));
        courseWork.setSource_table(paramMap.get("source_table") == null ? null : String.valueOf(paramMap.get("source_table")));
        this.setEntity(queryMap, configMap, courseWork);
        System.out.println("课程作业修改成功");
        return success(1);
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

    private void applyCurrentStudentCourseFilter(Map<String, String> configMap, HttpServletRequest request) {
        StudentUsers studentUsers = resolveCurrentStudentUsers(request);
        if (studentUsers == null || studentUsers.getStudent_users_id() == null) {
            return;
        }
        List<CourseSelectionInformation> selectionList = getApprovedSelections(studentUsers.getStudent_users_id());
        configMap.put(FindConfig.SQLHWERE, buildStudentCourseSql(selectionList));
    }

    private List<CourseSelectionInformation> getApprovedSelections(Integer studentUsersId) {
        Map<String, String> selectionQuery = new HashMap<>();
        selectionQuery.put("student_users", String.valueOf(studentUsersId));
        selectionQuery.put("examine_state", "已通过");
        return courseSelectionInformationService.select(selectionQuery, new HashMap<>()).getResultList();
    }

    private String buildStudentCourseSql(List<CourseSelectionInformation> selectionList) {
        if (selectionList == null || selectionList.isEmpty()) {
            return "1 = 0";
        }

        Set<Integer> courseInformationIds = new LinkedHashSet<>();
        Set<String> courseNames = new LinkedHashSet<>();
        for (CourseSelectionInformation selection : selectionList) {
            Integer sourceId = selection.getSource_id();
            if (sourceId != null && sourceId > 0) {
                courseInformationIds.add(sourceId);
            }
            if (selection.getCourse_name() != null && !selection.getCourse_name().trim().isEmpty()) {
                courseNames.add(selection.getCourse_name().trim());
            }
        }

        List<String> conditions = new ArrayList<>();
        if (!courseInformationIds.isEmpty()) {
            StringBuilder idSql = new StringBuilder("course_information_id in (");
            for (Integer courseInformationId : courseInformationIds) {
                idSql.append(courseInformationId).append(",");
            }
            idSql.deleteCharAt(idSql.length() - 1);
            idSql.append(")");
            conditions.add(idSql.toString());
        }

        if (!courseNames.isEmpty()) {
            StringBuilder nameSql = new StringBuilder("course_name in (");
            for (String courseName : courseNames) {
                nameSql.append("'").append(courseName.replace("'", "''")).append("',");
            }
            nameSql.deleteCharAt(nameSql.length() - 1);
            nameSql.append(")");
            conditions.add(nameSql.toString());
        }

        if (conditions.isEmpty()) {
            return "1 = 0";
        }

        StringBuilder sqlWhere = new StringBuilder("(");
        for (String condition : conditions) {
            sqlWhere.append(condition).append(" or ");
        }
        sqlWhere.delete(sqlWhere.length() - 4, sqlWhere.length());
        sqlWhere.append(")");
        return sqlWhere.toString();
    }
}
