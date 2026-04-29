package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 学习行为：(LearningBehavior)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "LearningBehavior")
public class LearningBehavior implements Serializable {

    // LearningBehavior编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "learning_behavior_id")
    private Integer learning_behavior_id;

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
    // 学习日期
    @Basic
    private String study_date;
    // 学习时长
    @Basic
    private Double learning_duration;
    // 学习时段
    @Basic
    private String learning_period;
    // 观看进度
    @Basic
    private String watch_progress;
    // 学习天数
    @Basic
    private Double learning_days;
    // 学习习惯
    @Basic
    private String study_habit;
    // 学习打卡
    @Basic
    private String learn_to_punch_in;
    // 学习报告
    @Basic
    private String learning_report;
    // 视频完成率
    @Basic
    private Double vuser_ideo_completion_rate;



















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
