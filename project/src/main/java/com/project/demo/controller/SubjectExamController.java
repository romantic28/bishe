package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.constant.FindConfig;
import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.AccessToken;
import com.project.demo.entity.CourseInformation;
import com.project.demo.entity.CourseSelectionInformation;
import com.project.demo.entity.MessageInform;
import com.project.demo.entity.StudentUsers;
import com.project.demo.entity.Subject;
import com.project.demo.entity.SubjectExam;
import com.project.demo.entity.TeacherUser;
import com.project.demo.service.AccessTokenService;
import com.project.demo.service.CourseInformationService;
import com.project.demo.service.CourseSelectionInformationService;
import com.project.demo.service.MessageInformService;
import com.project.demo.service.StudentUsersService;
import com.project.demo.service.SubjectExamService;
import com.project.demo.service.SubjectService;
import com.project.demo.service.TeacherUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 科目模块的考试
 */
@RestController
@RequestMapping("subject_exam")
public class SubjectExamController extends BaseController<SubjectExam, SubjectExamService> {
    /**
     * 服务对象
     */
    @Autowired
    private SubjectService subjectService;

    @Autowired
    private CourseInformationService courseInformationService;

    @Autowired
    private AccessTokenService accessTokenService;

    @Autowired
    private StudentUsersService studentUsersService;

    @Autowired
    private CourseSelectionInformationService courseSelectionInformationService;

    @Autowired
    private MessageInformService messageInformService;

    @Autowired
    private TeacherUserService teacherUserService;

    @Autowired
    public SubjectExamController(SubjectExamService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String, Object> bodyMap = service.readBody(request.getReader());
        fillSubjectNameBySubjectId(bodyMap);
        fillCourseNameByCourseInformationId(bodyMap);
        fillTeacherIdFromLogin(request, bodyMap);

        SubjectExam subjectExam = JSON.parseObject(JSON.toJSONString(bodyMap), SubjectExam.class);
        if (subjectExam.getSubject_name() == null || subjectExam.getSubject_name().trim().isEmpty()) {
            throw new IllegalArgumentException("必须选择科目");
        }
        if (subjectExam.getCourse_name() == null || subjectExam.getCourse_name().trim().isEmpty()) {
            throw new IllegalArgumentException("必须选择课程");
        }
        if (subjectExam.getName() == null || subjectExam.getName().trim().isEmpty()) {
            throw new IllegalArgumentException("名称不能为空");
        }

        this.service.insert(bodyMap);
        System.out.println("试卷新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String, String> queryMap = this.service.readQuery(request);
        Map<String, Object> bodyMap = this.service.readBody(request.getReader());
        fillSubjectNameBySubjectId(bodyMap);
        fillCourseNameByCourseInformationId(bodyMap);

        SubjectExam oldExam = findExamByQuery(queryMap);
        this.service.update(queryMap, this.service.readConfig(request), bodyMap);
        notifyStudentsWhenPublished(oldExam, bodyMap, queryMap);
        return success(1);
    }

    @PostMapping("/publish")
    @Transactional
    public Map<String, Object> publish(HttpServletRequest request) {
        Map<String, String> queryMap = this.service.readQuery(request);
        SubjectExam subjectExam = findExamByQuery(queryMap);
        if (subjectExam == null) {
            throw new IllegalArgumentException("试卷不存在");
        }

        if (!"启用".equals(subjectExam.getStatus())) {
            Map<String, Object> bodyMap = new HashMap<>();
            bodyMap.put("status", "启用");
            this.service.update(queryMap, this.service.readConfig(request), bodyMap);
            subjectExam.setStatus("启用");
            publishExamToSelectedStudents(subjectExam);
        }
        return success(1);
    }

    @RequestMapping(value = "/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        this.service.delete(service.readQuery(request), service.readConfig(request));
        return success(1);
    }

    @Override
    @RequestMapping("/get_obj")
    public Map<String, Object> obj(HttpServletRequest request) {
        Map<String, String> queryMap = this.service.readQuery(request);
        Map<String, String> configMap = this.service.readConfig(request);

        Integer studentUsersId = getCurrentStudentUsersId(request);
        if (studentUsersId != null) {
            applyStudentCourseFilter(configMap, studentUsersId);
        }

        List<SubjectExam> resultList = this.service.select(queryMap, configMap).getResultList();
        if (resultList.size() > 0) {
            Map<String, Object> map = new HashMap<>();
            map.put("obj", resultList.get(0));
            return success(map);
        }
        return success(null);
    }

    @Override
    @RequestMapping("/get_list")
    public Map<String, Object> getList(HttpServletRequest request) {
        Map<String, String> queryMap = this.service.readQuery(request);
        Map<String, String> configMap = this.service.readConfig(request);

        Integer studentUsersId = getCurrentStudentUsersId(request);
        if (studentUsersId != null) {
            applyStudentCourseFilter(configMap, studentUsersId);
        }

        Map<String, Object> map = this.service.selectToPage(queryMap, configMap);
        return success(map);
    }

    private void fillSubjectNameBySubjectId(Map<String, Object> bodyMap) {
        Object subjectIdObj = bodyMap.get("subject_id");
        if (subjectIdObj == null) {
            return;
        }

        String subjectName = bodyMap.get("subject_name") == null ? null : String.valueOf(bodyMap.get("subject_name"));
        if (subjectName != null && !subjectName.trim().isEmpty()) {
            return;
        }

        Map<String, String> subjectQuery = new HashMap<>();
        subjectQuery.put("subject_id", String.valueOf(subjectIdObj));
        Subject subject = subjectService.findOne(subjectQuery);
        if (subject != null && subject.getName() != null) {
            bodyMap.put("subject_name", subject.getName());
        }
    }

    private void fillCourseNameByCourseInformationId(Map<String, Object> bodyMap) {
        Object courseInformationIdObj = bodyMap.get("course_information_id");
        if (courseInformationIdObj == null) {
            return;
        }

        String courseName = bodyMap.get("course_name") == null ? null : String.valueOf(bodyMap.get("course_name"));
        if (courseName != null && !courseName.trim().isEmpty()) {
            return;
        }        Map<String, String> courseQuery = new HashMap<>();
        courseQuery.put("course_information_id", String.valueOf(courseInformationIdObj));
        CourseInformation courseInformation = courseInformationService.findOne(courseQuery);
        if (courseInformation != null && courseInformation.getCourse_name() != null) {
            bodyMap.put("course_name", courseInformation.getCourse_name());
        }
    }    /**
     * 从登录 token 解析 user_id，查询 teacher_user 表得到 teacher_user_id，写入 subject_exam.teacher_id。
     * 教师端新增试卷时由服务端赋值；不信任请求体中的 teacher_id，避免伪造。
     */
    private void fillTeacherIdFromLogin(HttpServletRequest request, Map<String, Object> bodyMap) {
        bodyMap.remove("teacher_id");
        Integer userId = getCurrentUserIdFromToken(request);
        if (userId == null) {
            return;
        }
        Map<String, String> teacherQuery = new HashMap<>();
        teacherQuery.put("user_id", String.valueOf(userId));
        TeacherUser teacherUser = teacherUserService.findOne(teacherQuery);
        if (teacherUser != null && teacherUser.getTeacher_user_id() != null) {
            bodyMap.put("teacher_id", teacherUser.getTeacher_user_id());
        }
    }    private Integer getCurrentUserIdFromToken(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        if (token == null || token.trim().isEmpty()) {
            return null;
        }
        Map<String, String> tokenQuery = new HashMap<>();
        tokenQuery.put("token", token);
        AccessToken accessToken = accessTokenService.findOne(tokenQuery);
        if (accessToken == null || accessToken.getUser_id() == null) {
            return null;
        }
        return accessToken.getUser_id();
    }

    private Integer getCurrentStudentUsersId(HttpServletRequest request) {
        String token = request.getHeader("x-auth-token");
        if (token == null || token.trim().isEmpty()) {
            return null;
        }        Map<String, String> tokenQuery = new HashMap<>();
        tokenQuery.put("token", token);
        AccessToken accessToken = accessTokenService.findOne(tokenQuery);
        if (accessToken == null || accessToken.getUser_id() == null) {
            return null;
        }

        Map<String, String> studentQuery = new HashMap<>();
        studentQuery.put("user_id", String.valueOf(accessToken.getUser_id()));
        StudentUsers studentUsers = studentUsersService.findOne(studentQuery);
        if (studentUsers == null) {
            return null;
        }

        return studentUsers.getStudent_users_id();
    }

    private void applyStudentCourseFilter(Map<String, String> configMap, Integer studentUsersId) {
        List<CourseSelectionInformation> selectionList = getApprovedSelections(studentUsersId);
        String studentCourseSql = buildStudentCourseSql(selectionList);
        configMap.put(FindConfig.SQLHWERE, studentCourseSql);
    }

    private List<CourseSelectionInformation> getApprovedSelections(Integer studentUsersId) {
        Map<String, String> courseSelectionQuery = new HashMap<>();
        courseSelectionQuery.put("student_users", String.valueOf(studentUsersId));
        courseSelectionQuery.put("examine_state", "已通过");
        return courseSelectionInformationService.select(courseSelectionQuery, new HashMap<>()).getResultList();
    }

    private String buildStudentCourseSql(List<CourseSelectionInformation> selectionList) {
        if (selectionList == null || selectionList.isEmpty()) {
            return "1 = 0";
        }

        Set<Integer> courseInformationIds = new LinkedHashSet<>();
        Set<String> courseNames = new LinkedHashSet<>();
        for (CourseSelectionInformation selection : selectionList) {
            // 仅使用有效的课程主键：0 多为历史默认占位，与 course_information 主键无关，避免 IN (0) 误判
            Integer sid = selection.getSource_id();
            if (sid != null && sid > 0) {
                courseInformationIds.add(sid);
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

    private SubjectExam findExamByQuery(Map<String, String> queryMap) {
        if (queryMap == null || queryMap.isEmpty()) {
            return null;
        }
        List<SubjectExam> resultList = this.service.select(queryMap, new HashMap<>()).getResultList();
        if (resultList.isEmpty()) {
            return null;
        }
        return resultList.get(0);
    }

    private void notifyStudentsWhenPublished(SubjectExam oldExam, Map<String, Object> bodyMap, Map<String, String> queryMap) {
        String newStatus = bodyMap.get("status") == null ? null : String.valueOf(bodyMap.get("status"));
        if (!"启用".equals(newStatus)) {
            return;
        }
        if (oldExam != null && "启用".equals(oldExam.getStatus())) {
            return;
        }
        SubjectExam latestExam = findExamByQuery(queryMap);
        if (latestExam != null) {
            publishExamToSelectedStudents(latestExam);
        }
    }

    private void publishExamToSelectedStudents(SubjectExam subjectExam) {
        if (subjectExam == null || subjectExam.getCourse_information_id() == null) {
            return;
        }

        Map<String, String> courseSelectionQuery = new HashMap<>();
        courseSelectionQuery.put("source_id", String.valueOf(subjectExam.getCourse_information_id()));
        courseSelectionQuery.put("examine_state", "已通过");
        List<CourseSelectionInformation> selectionList = courseSelectionInformationService
                .select(courseSelectionQuery, new HashMap<>())
                .getResultList();

        Set<Integer> studentUserIds = new LinkedHashSet<>();
        for (CourseSelectionInformation selection : selectionList) {
            Integer studentUsersId = selection.getStudent_users();
            if (studentUsersId == null) {
                continue;
            }
            Map<String, String> studentQuery = new HashMap<>();
            studentQuery.put("student_users_id", String.valueOf(studentUsersId));
            StudentUsers studentUsers = studentUsersService.findOne(studentQuery);
            if (studentUsers != null && studentUsers.getUserId() != null) {
                studentUserIds.add(studentUsers.getUserId());
            }
        }

        Timestamp now = Timestamp.valueOf(LocalDateTime.now());
        String title = "新试卷发布：" + subjectExam.getName();
        String content = "您选择的课程《" + subjectExam.getCourse_name() + "》有新试卷发布，请及时前往完成。";
        for (Integer userId : studentUserIds) {
            if (hasPublishedNotification(userId, title, content)) {
                continue;
            }
            MessageInform messageInform = new MessageInform();
            messageInform.setUser_id(Double.valueOf(userId));
            messageInform.setTitle(title);
            messageInform.setState("未读");
            messageInform.setType("考试通知");
            messageInform.setContent(content);
            messageInform.setCreate_time(now);
            messageInform.setUpdate_time(now);
            messageInformService.insert(messageInform);
        }
    }

    private boolean hasPublishedNotification(Integer userId, String title, String content) {
        Map<String, String> queryMap = new HashMap<>();
        queryMap.put("user_id", String.valueOf(Double.valueOf(userId)));
        queryMap.put("title", title);
        queryMap.put("type", "考试通知");
        queryMap.put("content", content);
        List<MessageInform> resultList = messageInformService.select(queryMap, new HashMap<>()).getResultList();
        return !resultList.isEmpty();
    }
}
