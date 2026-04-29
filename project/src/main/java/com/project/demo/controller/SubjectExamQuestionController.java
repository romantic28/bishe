package com.project.demo.controller;

import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.SubjectExamQuestion;
import com.project.demo.service.SubjectExamQuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 科目模块-题库
 *
 */
@RestController
@RequestMapping("subject_exam_question")
public class SubjectExamQuestionController extends BaseController<SubjectExamQuestion, SubjectExamQuestionService> {
    /**
     * 服务对象
     */
    @Autowired
    public SubjectExamQuestionController(SubjectExamQuestionService service) {
        setService(service);
    }

    @RequestMapping(value = "/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        Map<String, String> queryMap = this.service.readQuery(request);
        fixExamIdQueryKey(queryMap);

        if (queryMap.isEmpty() || queryMap.get("exam_question_id") == null) {
            throw new IllegalArgumentException("缺少删除条件exam_question_id，已阻止全表删除");
        }

        this.service.delete(queryMap, this.service.readConfig(request));
        return success(1);
    }

    @RequestMapping("/get_obj")
    public Map<String, Object> obj(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        fixExamIdQueryKey(queryMap);        Query select = service.select(queryMap, service.readConfig(request));
        List<?> resultList = select.getResultList();
        if (resultList.size() > 0) {
            Map<String, Object> map = new HashMap<>();
            map.put("obj", resultList.get(0));
            return success(map);
        }
        return success(null);
    }    @RequestMapping("/get_list")
    public Map<String, Object> getList(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        fixExamIdQueryKey(queryMap);        Map<String, Object> map = service.selectToPage(queryMap, service.readConfig(request));
        return success(map);
    }    private void fixExamIdQueryKey(Map<String, String> queryMap) {
        if (queryMap.get("subject_exam_id") != null) {
            queryMap.put("exam_id", queryMap.remove("subject_exam_id"));
        }
    }
}