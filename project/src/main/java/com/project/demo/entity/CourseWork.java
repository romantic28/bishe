package com.project.demo.entity;

import java.sql.Timestamp;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 课程作业：(CourseWork)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "CourseWork")
public class CourseWork implements Serializable {

    // CourseWork编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_work_id")
    private Integer course_work_id;

    // 课程编号
    @Basic
    private String course_number;
    // 课程名称
    @Basic
    private String course_name;
    // 课程类别
    @Basic
    private String course_category;
    // 教师用户
    @Basic
    private Integer teacher_user;
    // 教师姓名
    @Basic
    private String teachers_name;
    // 学生用户
    @Basic
    private Integer student_users;
    // 学生姓名
    @Basic
    private String student_name;
    // 布置编号
    @Basic
    private String arrangement_no;
    // 作业标题
    @Basic
    private String job_title;
    // 提交期限
    @Basic
    private String deadline_for_submission;
    // 作业要求
    @Basic
    private String job_requirements;
    // 评分标准
    @Basic
    private String scoring_criteria;
    // 作业提交率
    @Basic
    private Double job_submission_rate;
    // 关联课程信息ID
    @Basic
    @Column(name = "course_information_id")
    private Integer course_information_id;

    // 提交作业限制次数
    @Basic
    @Column(name = "student_homework_limit_times")
    private String student_homework_limit_times;

    // 额外信息
    @Basic
    @Column(name = "extra")
    private String extra;
    // 来源表
    @Basic
    @Column(name = "source_table")
    private String source_table;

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
