package com.project.demo.entity;


import lombok.Getter;
import lombok.Setter;

import javax.persistence.*;
import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 考试
 */
@Setter
@Getter
@Entity
public class SubjectExam implements Serializable {

    private static final long serialVersionUID = -89845695959527153L;

    /**
     * 考试id：[0,10000]
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "exam_id")
    private Integer exam_id;

    /**
     * 关联科目ID
     */
    @Basic
    @Column(name = "subject_id")
    private Integer subject_id;

    /**
     * 科目名称
     */
    @Basic
    @Column(name = "subject_name")
    private String subject_name;

    /**
     * 关联课程信息ID
     */
    @Basic
    @Column(name = "course_information_id")
    private Integer course_information_id;

    /**
     * 课程名称
     */
    @Basic
    @Column(name = "course_name")
    private String course_name;

    /**
     * 考试名称：[2,32]
     */
    @Basic
    @Column(name = "name")
    private String name;

    /**
     * 考试描述
     */
    @Basic
    @Column(name = "exam_desc")
    private String exam_desc;

    /**
     * 答题时长
     */
    @Basic
    @Column(name = "duration")
    private Integer duration;

    /**
     * 总分
     */
    @Basic
    @Column(name = "score")
    private Double score;

    /**
     * 状态：启用、禁用
     */
    @Basic
    @Column(name = "status")
    private String status;

    /**
     * 出题教师ID
     */
    @Basic
    @Column(name = "teacher_id")
    private Integer teacher_id;

     /**
      * 开放开始时间
      */
     @Basic
     @Column(name = "open_start")
     private Timestamp open_start;

     /**
      * 开放结束时间
      */
     @Basic
     @Column(name = "open_end")
     private Timestamp open_end;

     /**
      * 多次答题
      */
     @Basic
     @Column(name = "reuse_state")
     private String reuse_state;

    /**
     * 创建时间：
     */

    @Basic
    @Column(name = "create_time")
    private Timestamp createTime;

    /**
     * 更新时间：
     */

    @Basic
    @Column(name = "update_time")
    private Timestamp updateTime;

}
