package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 选课信息：(CourseSelectionInformation)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "CourseSelectionInformation")
public class CourseSelectionInformation implements Serializable {

    // CourseSelectionInformation编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_selection_information_id")
    private Integer course_selection_information_id;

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
    // 选课人数
    @Basic
    private String number_of_elective_courses;
    // 选课说明
    @Basic
    private String course_selection_description;





    // 审核状态
    @Basic
    private String examine_state;








    // 审核回复
    @Basic
    private String examine_reply;





		// 授课限制次数
	@Basic
	@Column(name = "lecture_record_limit_times")
	private String lecture_record_limit_times;
		// 教学资源限制次数
	@Basic
	@Column(name = "teaching_resources_limit_times")
	private String teaching_resources_limit_times;
	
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
