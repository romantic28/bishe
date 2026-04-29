package com.project.demo.controller;

import com.project.demo.entity.LearningBehavior;
import com.project.demo.service.LearningBehaviorService;
import com.alibaba.fastjson.JSON;
import com.project.demo.controller.base.BaseController;
import org.hibernate.SQLQuery;
import org.hibernate.transform.Transformers;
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
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.*;


/**
 * 学习行为：(LearningBehavior)表控制层
 *
 */
@RestController
@RequestMapping("/learning_behavior")
public class LearningBehaviorController extends BaseController<LearningBehavior, LearningBehaviorService> {

    /**
     * 学习行为对象
     */
    @Autowired
    public LearningBehaviorController(LearningBehaviorService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        LearningBehavior learning_behavior = new LearningBehavior();
            learning_behavior.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                learning_behavior.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                learning_behavior.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                learning_behavior.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                learning_behavior.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                learning_behavior.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                learning_behavior.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                learning_behavior.setStudy_date(paramMap.get("study_date")==null?null:String.valueOf(paramMap.get("study_date")));
                learning_behavior.setLearning_duration(paramMap.get("learning_duration")==null?null:Double.valueOf(String.valueOf(paramMap.get("learning_duration"))));
                learning_behavior.setLearning_period(paramMap.get("learning_period")==null?null:String.valueOf(paramMap.get("learning_period")));
                learning_behavior.setWatch_progress(paramMap.get("watch_progress")==null?null:String.valueOf(paramMap.get("watch_progress")));
                learning_behavior.setLearning_days(paramMap.get("learning_days")==null?null:Double.valueOf(String.valueOf(paramMap.get("learning_days"))));
                learning_behavior.setStudy_habit(paramMap.get("study_habit")==null?null:String.valueOf(paramMap.get("study_habit")));
                learning_behavior.setLearn_to_punch_in(paramMap.get("learn_to_punch_in")==null?null:String.valueOf(paramMap.get("learn_to_punch_in")));
                learning_behavior.setLearning_report(paramMap.get("learning_report")==null?null:String.valueOf(paramMap.get("learning_report")));
                learning_behavior.setVuser_ideo_completion_rate(paramMap.get("vuser_ideo_completion_rate")==null?null:Double.valueOf(String.valueOf(paramMap.get("vuser_ideo_completion_rate"))));
                                    learning_behavior.setExtra(paramMap.get("extra")==null?null:String.valueOf(paramMap.get("extra")));
        learning_behavior.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        learning_behavior.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        learning_behavior.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                                                            learning_behavior.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(learning_behavior);
        System.out.println("学习行为新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        LearningBehavior learning_behavior = new LearningBehavior();
            learning_behavior.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                    learning_behavior.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                    learning_behavior.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                    learning_behavior.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    learning_behavior.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                    learning_behavior.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                    learning_behavior.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                    learning_behavior.setStudy_date(paramMap.get("study_date")==null?null:String.valueOf(paramMap.get("study_date")));
                    learning_behavior.setLearning_duration(paramMap.get("learning_duration")==null?null:Double.valueOf(String.valueOf(paramMap.get("learning_duration"))));
                    learning_behavior.setLearning_period(paramMap.get("learning_period")==null?null:String.valueOf(paramMap.get("learning_period")));
                    learning_behavior.setWatch_progress(paramMap.get("watch_progress")==null?null:String.valueOf(paramMap.get("watch_progress")));
                    learning_behavior.setLearning_days(paramMap.get("learning_days")==null?null:Double.valueOf(String.valueOf(paramMap.get("learning_days"))));
                    learning_behavior.setStudy_habit(paramMap.get("study_habit")==null?null:String.valueOf(paramMap.get("study_habit")));
                    learning_behavior.setLearn_to_punch_in(paramMap.get("learn_to_punch_in")==null?null:String.valueOf(paramMap.get("learn_to_punch_in")));
                    learning_behavior.setLearning_report(paramMap.get("learning_report")==null?null:String.valueOf(paramMap.get("learning_report")));
                    learning_behavior.setVuser_ideo_completion_rate(paramMap.get("vuser_ideo_completion_rate")==null?null:Double.valueOf(String.valueOf(paramMap.get("vuser_ideo_completion_rate"))));
                                        learning_behavior.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        learning_behavior.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        learning_behavior.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                this.setEntity(queryMap,configMap,learning_behavior);
        System.out.println("学习行为修改成功");
        return success(1);
    }




}
