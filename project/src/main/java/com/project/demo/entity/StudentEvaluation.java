package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 学生评价：(StudentEvaluation)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "StudentEvaluation")
public class StudentEvaluation implements Serializable {

    // StudentEvaluation编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "student_evaluation_id")
    private Integer student_evaluation_id;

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
    // 授课标题
    @Basic
    private String lecture_title;
    // 评价等级
    @Basic
    private String evaluation_grade;
    // 评价内容
    @Basic
    private String evaluation_content;



















		    // 额外信息
    @Basic
    @Column(name = "extra")
    private String extra;
	// 来源表
	@Basic
	@Column(name = "source_table")
	private String source_table;
	
	// 来源ID
	@Basic
	@Column(name = "source_id")
	private Integer source_id;
	
	// 来源用户ID
	@Basic
	@Column(name = "source_user_id")
	private Integer source_user_id;
						


                                            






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
