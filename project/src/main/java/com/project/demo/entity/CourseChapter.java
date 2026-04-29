package com.project.demo.entity;

import java.sql.Timestamp;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 课程章节：(CourseChapter)表实体类
 */
@Setter
@Getter
@Entity(name = "CourseChapter")
public class CourseChapter implements Serializable {

    // 章节ID
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "chapter_id")
    private Integer chapter_id;

    // 课程ID
    @Basic
    private Integer course_information_id;

    // 章节编号
    @Basic
    private String chapter_number;

    // 章节名称
    @Basic
    private String chapter_name;

    // 章节排序
    @Basic
    private Integer chapter_order;

    // 章节描述
    @Basic
    private String chapter_description;

    // 创建时间
    @Basic
    private Timestamp create_time;

    // 创建用户ID
    @Basic
    private Integer create_by;

    // 更新时间
    @Basic
    private Timestamp update_time;
}
