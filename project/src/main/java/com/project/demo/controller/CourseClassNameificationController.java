package com.project.demo.controller;

import com.project.demo.entity.CourseClassNameification;
import com.project.demo.service.CourseClassNameificationService;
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
 * 课程分类：(CourseClassNameification)表控制层
 *
 */
@RestController
@RequestMapping("/course_class_nameification")
public class CourseClassNameificationController extends BaseController<CourseClassNameification, CourseClassNameificationService> {

    /**
     * 课程分类对象
     */
    @Autowired
    public CourseClassNameificationController(CourseClassNameificationService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        CourseClassNameification course_class_nameification = new CourseClassNameification();
            course_class_nameification.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                                                                                    course_class_nameification.setCreate_by(paramMap.get("create_by")==null?null:Integer.valueOf(String.valueOf(paramMap.get("create_by"))));
        this.addEntity(course_class_nameification);
        System.out.println("课程分类新增成功");
        return success(1);
    }

    @PostMapping("/set")
    @Transactional
    public Map<String, Object> set(HttpServletRequest request) throws IOException {
        Map<String,String> queryMap = service.readQuery(request);
        Map<String,String> configMap = service.readConfig(request);
        Map<String,Object> paramMap = service.readBody(request.getReader());
        CourseClassNameification course_class_nameification = new CourseClassNameification();
            course_class_nameification.setCourse_category(paramMap.get("course_category")==null?null:String.valueOf(paramMap.get("course_category")));
                                            this.setEntity(queryMap,configMap,course_class_nameification);
        System.out.println("课程分类修改成功");
        return success(1);
    }




}
