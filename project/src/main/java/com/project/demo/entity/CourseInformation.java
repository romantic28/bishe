package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 课程信息：(CourseInformation)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "CourseInformation")
public class CourseInformation implements Serializable {

    // CourseInformation编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_information_id")
    private Integer course_information_id;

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
    // 上课时间
    @Basic
    private String class_name_time;
    // 难度级别
    @Basic
    private String difficulty_level;
    // 课程封面
    @Basic
    private String course_cover;
    // 课程简介
    @Basic
    private String course_introduction;
    // 课程详情
    @Basic
    private String course_specificss;

    // 点击数
    @Basic
    private Integer hits;

    // 点赞数
    @Basic
    private Integer praise_len;

    // 收藏数
    @Basic
    private Integer collect_len;

    // 评论数
    @Basic
    private Integer comment_len;

    // 审核状态
    @Basic
    private String examine_state;













		// 选课限制次数
	@Basic
	@Column(name = "course_selection_information_limit_times")
	private String course_selection_information_limit_times;
	
							


                                            
    // 进度检查项
	@Basic
	@Column(name = "check_item")
	private String check_item;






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
