package com.project.demo.controller;

import com.project.demo.entity.StudentHomework;
import com.project.demo.service.StudentHomeworkService;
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
 * 学生作业：(StudentHomework)表控制层
 *
 */
@RestController
@RequestMapping("/student_homework")
public class StudentHomeworkController extends BaseController<StudentHomework, StudentHomeworkService> {

    /**
     * 学生作业对象
     */
    @Autowired
    public StudentHomeworkController(StudentHomeworkService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        StudentHomework student_homework = new StudentHomework();
            student_homework.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                student_homework.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                student_homework.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                student_homework.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                student_homework.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                student_homework.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                student_homework.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                student_homework.setArrangement_no(paramMap.get("arrangement_no")==null?null:String.valueOf(paramMap.get("arrangement_no")));
                student_homework.setJob_title(paramMap.get("job_title")==null?null:String.valueOf(paramMap.get("job_title")));
                student_homework.setDate_of_submission(paramMap.get("date_of_submission")==null?null:String.valueOf(paramMap.get("date_of_submission")));
                student_homework.setJob_file(paramMap.get("job_file")==null?null:String.valueOf(paramMap.get("job_file")));
                student_homework.setTeacher_rating(paramMap.get("teacher_rating")==null?null:Double.valueOf(String.valueOf(paramMap.get("teacher_rating"))));
                student_homework.setFeedback_comments(paramMap.get("feedback_comments")==null?null:String.valueOf(paramMap.get("feedback_comments")));
                                        student_homework.setExtra(paramMap.get("extra")==null?null:String.valueOf(paramMap.get("extra")));
        student_homework.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        student_homework.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        student_homework.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                                                        student_homework.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(student_homework);
        String sql = "SELECT MAX(student_homework_id) AS max FROM "+"`student_homework`";
        Query select = service.runCountSql(sql);
        Integer max = (Integer) select.getSingleResult();
        sql = ("SELECT count(*) as count FROM `course_work` INNER JOIN `student_homework` ON course_work.arrangement_no=student_homework.arrangement_no WHERE course_work.deadline_for_submission < student_homework.date_of_submission AND student_homework.student_homework_id="+max).replaceAll("&#60;","<");
        select = service.runCountSql(sql);
        Integer count = Integer.valueOf(String.valueOf(select.getSingleResult()));
        if(count>0){
            sql = "delete from "+"student_homework"+" WHERE "+"student_homework_id"+" ="+max;
            select = service.runCountSql(sql);
            select.executeUpdate();
            return error(30000,"已经超过提交作业的期限");
        }
        System.out.println("学生作业新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        StudentHomework student_homework = new StudentHomework();
            student_homework.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                    student_homework.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                    student_homework.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                    student_homework.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    student_homework.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                    student_homework.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                    student_homework.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                    student_homework.setArrangement_no(paramMap.get("arrangement_no")==null?null:String.valueOf(paramMap.get("arrangement_no")));
                    student_homework.setJob_title(paramMap.get("job_title")==null?null:String.valueOf(paramMap.get("job_title")));
                    student_homework.setDate_of_submission(paramMap.get("date_of_submission")==null?null:String.valueOf(paramMap.get("date_of_submission")));
                    student_homework.setJob_file(paramMap.get("job_file")==null?null:String.valueOf(paramMap.get("job_file")));
                    student_homework.setTeacher_rating(paramMap.get("teacher_rating")==null?null:Double.valueOf(String.valueOf(paramMap.get("teacher_rating"))));
                    student_homework.setFeedback_comments(paramMap.get("feedback_comments")==null?null:String.valueOf(paramMap.get("feedback_comments")));
                                            student_homework.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        student_homework.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        student_homework.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
            this.setEntity(queryMap,configMap,student_homework);
        System.out.println("学生作业修改成功");
        return success(1);
    }




}
