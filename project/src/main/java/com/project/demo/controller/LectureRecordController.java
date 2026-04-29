package com.project.demo.controller;

import com.project.demo.entity.LectureRecord;
import com.project.demo.service.LectureRecordService;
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
 * 授课记录：(LectureRecord)表控制层
 *
 */
@RestController
@RequestMapping("/lecture_record")
public class LectureRecordController extends BaseController<LectureRecord, LectureRecordService> {

    /**
     * 授课记录对象
     */
    @Autowired
    public LectureRecordController(LectureRecordService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        LectureRecord lecture_record = new LectureRecord();
            lecture_record.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                lecture_record.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                lecture_record.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                lecture_record.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                lecture_record.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                lecture_record.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                lecture_record.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                lecture_record.setLecture_title(paramMap.get("lecture_title")==null?null:String.valueOf(paramMap.get("lecture_title")));
                if (paramMap.get("lecture_time" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("lecture_time" )))) {
            String timStr = String.valueOf(paramMap.get("lecture_time" ));
            lecture_record.setLecture_time(parseToTimestamp(timStr));
        } else {
            lecture_record.setLecture_time(null);
        }
                lecture_record.setTeaching_content(paramMap.get("teaching_content")==null?null:String.valueOf(paramMap.get("teaching_content")));
                lecture_record.setLecture_documents(paramMap.get("lecture_documents")==null?null:String.valueOf(paramMap.get("lecture_documents")));
                lecture_record.setLearning_behavior_limit_times(paramMap.get("learning_behavior_limit_times")==null?null:String.valueOf(paramMap.get("learning_behavior_limit_times")));
            lecture_record.setStudent_evaluation_limit_times(paramMap.get("student_evaluation_limit_times")==null?null:String.valueOf(paramMap.get("student_evaluation_limit_times")));
            lecture_record.setCourse_work_limit_times(paramMap.get("course_work_limit_times")==null?null:String.valueOf(paramMap.get("course_work_limit_times")));
                            lecture_record.setExtra(paramMap.get("extra")==null?null:String.valueOf(paramMap.get("extra")));
        lecture_record.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        lecture_record.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        lecture_record.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                                                                    lecture_record.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(lecture_record);
        System.out.println("授课记录新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        LectureRecord lecture_record = new LectureRecord();
            lecture_record.setCourse_number(paramMap.get("course_number")==null?null:String.valueOf(paramMap.get("course_number")));
                    lecture_record.setCourse_name(paramMap.get("course_name")==null?null:String.valueOf(paramMap.get("course_name")));
                    lecture_record.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                    lecture_record.setTeacher_user(paramMap.get("teacher_user")==null?null:Integer.valueOf(String.valueOf(paramMap.get("teacher_user"))));
                    lecture_record.setTeachers_name(paramMap.get("teachers_name")==null?null:String.valueOf(paramMap.get("teachers_name")));
                    lecture_record.setStudent_users(paramMap.get("student_users")==null?null:Integer.valueOf(String.valueOf(paramMap.get("student_users"))));
                    lecture_record.setStudent_name(paramMap.get("student_name")==null?null:String.valueOf(paramMap.get("student_name")));
                    lecture_record.setLecture_title(paramMap.get("lecture_title")==null?null:String.valueOf(paramMap.get("lecture_title")));
                    if (paramMap.get("lecture_time" ) != null && !StringUtils.isEmpty(String.valueOf(paramMap.get("lecture_time" )))) {
            String timStr = String.valueOf(paramMap.get("lecture_time" ));
            lecture_record.setLecture_time(parseToTimestamp(timStr));
        } else {
            lecture_record.setLecture_time(null);
        }
                    lecture_record.setTeaching_content(paramMap.get("teaching_content")==null?null:String.valueOf(paramMap.get("teaching_content")));
                    lecture_record.setLecture_documents(paramMap.get("lecture_documents")==null?null:String.valueOf(paramMap.get("lecture_documents")));
                    lecture_record.setLearning_behavior_limit_times(paramMap.get("learning_behavior_limit_times")==null?null:String.valueOf(paramMap.get("learning_behavior_limit_times")));
            lecture_record.setStudent_evaluation_limit_times(paramMap.get("student_evaluation_limit_times")==null?null:String.valueOf(paramMap.get("student_evaluation_limit_times")));
            lecture_record.setCourse_work_limit_times(paramMap.get("course_work_limit_times")==null?null:String.valueOf(paramMap.get("course_work_limit_times")));
                            lecture_record.setSource_table(paramMap.get("source_table")==null?null:String.valueOf(paramMap.get("source_table")));
        lecture_record.setSource_id(paramMap.get("source_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_id"))));
        lecture_record.setSource_user_id(paramMap.get("source_user_id")==null?null:Integer.valueOf(String.valueOf(paramMap.get("source_user_id"))));
                        this.setEntity(queryMap,configMap,lecture_record);
        System.out.println("授课记录修改成功");
        return success(1);
    }




}
