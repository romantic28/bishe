package com.project.demo.controller;

import com.project.demo.controller.base.BaseController;
import com.project.demo.entity.SubjectUserAnswer;
import com.project.demo.service.SubjectUserAnswerService;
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
 * 科目模块-用户答题
 */
@RestController
@RequestMapping("subject_user_answer")
public class SubjectUserAnswerController extends BaseController<SubjectUserAnswer, SubjectUserAnswerService> {
    /**
     * 服务对象
     */
    @Autowired
    public SubjectUserAnswerController(SubjectUserAnswerService service) {
        setService(service);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String, String> queryMap = service.readQuery(request);
        fixQueryKey(queryMap);
        service.update(queryMap, service.readConfig(request), service.readBody(request.getReader()));
        return success(1);
    }

    @RequestMapping(value = "/del")
    @Transactional
    public Map<String, Object> del(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        fixQueryKey(queryMap);
        if (queryMap == null || queryMap.isEmpty()) {
            throw new IllegalArgumentException("删除失败：缺少删除条件，已阻止全表删除");
        }
        service.delete(queryMap, service.readConfig(request));
        return success(1);
    }

    @RequestMapping("/get_obj")
    public Map<String, Object> obj(HttpServletRequest request) {
        Map<String, String> queryMap = service.readQuery(request);
        fixQueryKey(queryMap);        Query select = service.select(queryMap, service.readConfig(request));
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
        fixQueryKey(queryMap);
        Map<String, Object> map = service.selectToPage(queryMap, service.readConfig(request));
        return success(map);
    }    private void fixQueryKey(Map<String, String> queryMap) {
        if (queryMap != null && queryMap.get("subject_user_answer_id") != null) {
            queryMap.put("user_answer_id", queryMap.remove("subject_user_answer_id"));
        }
    }
}