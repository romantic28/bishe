package com.project.demo.controller;

import com.alibaba.fastjson.JSON;
import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.ExamQuestionDatabase;
import com.project.demo.entity.Subject;
import com.project.demo.service.ExamQuestionDatabaseService;
import com.project.demo.service.SubjectService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 题库
 */
@RestController
@RequestMapping("exam_question_database")
public class ExamQuestionDatabaseController extends BaseController<ExamQuestionDatabase, ExamQuestionDatabaseService> {

    @Autowired
    private SubjectService subjectService;

    @Autowired
    public ExamQuestionDatabaseController(ExamQuestionDatabaseService service) {
        setService(service);
    }

    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String, Object> bodyMap = service.readBody(request.getReader());
        fixBodyKey(bodyMap);
        fillSubjectNameBySubjectId(bodyMap);

        ExamQuestionDatabase examQuestionDatabase = JSON.parseObject(JSON.toJSONString(bodyMap), ExamQuestionDatabase.class);
        if (examQuestionDatabase.getSubject_id() == null) {
            throw new IllegalArgumentException("必须选择科目");
        }

        this.service.insert(bodyMap);
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String, String> queryMap = this.service.readQuery(request);
        fixQueryKey(queryMap);

        Map<String, Object> bodyMap = this.service.readBody(request.getReader());
        fixBodyKey(bodyMap);
        fillSubjectNameBySubjectId(bodyMap);

        this.service.update(queryMap, this.service.readConfig(request), bodyMap);
        return success(1);
    }

    @RequestMapping(value = "/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        Map<String, String> queryMap = this.service.readQuery(request);
        fixQueryKey(queryMap);

        if (queryMap.isEmpty() || queryMap.get("exam_question_id") == null) {
            throw new IllegalArgumentException("缺少删除条件exam_question_id，已阻止全表删除");
        }

        this.service.delete(queryMap, this.service.readConfig(request));
        return success(1);
    }

    @RequestMapping("/get_obj")
    public Map<String, Object> obj(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        fixQueryKey(queryMap);

        Query select = service.select(queryMap, service.readConfig(request));
        List<?> resultList = select.getResultList();
        if (resultList.size() > 0) {
            Map<String, Object> map = new HashMap<>();
            map.put("obj", resultList.get(0));
            return success(map);
        }
        return success(null);
    }

    @RequestMapping("/get_list")
    public Map<String, Object> getList(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        fixQueryKey(queryMap);

        Map<String, Object> map = service.selectToPage(queryMap, service.readConfig(request));
        return success(map);
    }

    private void fixQueryKey(Map<String, String> queryMap) {
        if (queryMap.get("question_type") != null) {
            queryMap.put("type", queryMap.remove("question_type"));
        }
    }

    private void fixBodyKey(Map<String, Object> bodyMap) {
        if (bodyMap == null) {
            return;
        }
        if (bodyMap.get("question_type") != null) {
            bodyMap.put("type", bodyMap.remove("question_type"));
        }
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
}
