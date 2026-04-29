package com.project.demo.controller;

import com.project.demo.entity.StudentEvaluation;
import com.project.demo.service.StudentEvaluationService;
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
 * 学生评价：(StudentEvaluation)表控制层
 *
 */
@RestController
@RequestMapping("/student_evaluation")
public class StudentEvaluationController extends BaseController<StudentEvaluation, StudentEvaluationService> {

    /**
     * 学生评价对象
     */
    @Autowired
    public StudentEvaluationController(StudentEvaluationService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        StudentEvaluation student_evaluation = new StudentEvaluation();
            student_evaluation.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                student_evaluation.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                student_evaluation.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                student_evaluation.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                student_evaluation.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                student_evaluation.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                student_evaluation.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                student_evaluation.setLecture_title(paramMap.get("lecture_title")==null?null:String.valueOf(paramMap.get("lecture_title")));
                student_evaluation.setEvaluation_grade(paramMap.get("evaluation_grade")==null?null:String.valueOf(paramMap.get("evaluation_grade")));
                student_evaluation.setEvaluation_content(paramMap.get("evaluation_content")==null?null:String.valueOf(paramMap.get("evaluation_content")));
                    student_evaluation.setExtra(paramMap.get("extra")==null?null:String.valueOf(paramMap.get("extra")));
        student_evaluation.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        student_evaluation.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        student_evaluation.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                                                                            student_evaluation.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(student_evaluation);
        System.out.println("学生评价新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        StudentEvaluation student_evaluation = new StudentEvaluation();
            student_evaluation.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                    student_evaluation.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                    student_evaluation.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                    student_evaluation.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    student_evaluation.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                    student_evaluation.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                    student_evaluation.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                    student_evaluation.setLecture_title(paramMap.get("lecture_title")==null?null:String.valueOf(paramMap.get("lecture_title")));
                    student_evaluation.setEvaluation_grade(paramMap.get("evaluation_grade")==null?null:String.valueOf(paramMap.get("evaluation_grade")));
                    student_evaluation.setEvaluation_content(paramMap.get("evaluation_content")==null?null:String.valueOf(paramMap.get("evaluation_content")));
                        student_evaluation.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        student_evaluation.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        student_evaluation.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                                this.setEntity(queryMap,configMap,student_evaluation);
        System.out.println("学生评价修改成功");
        return success(1);
    }




}
