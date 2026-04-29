package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 课程分类：(CourseClassNameification)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "CourseClassNameification")
public class CourseClassNameification implements Serializable {

    // CourseClassNameification编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_class_nameification_id")
    private Integer course_class_nameification_id;

    // 课程类别
    @Basic
    private String course_category;



















							


                                            






    // 创建用户
    @Basic
    @Column(name = "create_by")
    private Integer create_by;

    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
