package com.project.demo.entity;

import java.sql.Timestamp;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 教师用户：(TeacherUser)表实体类
 */
@Setter
@Getter
@Entity(name = "TeacherUser")
public class TeacherUser implements Serializable {

    // TeacherUser编号（主键）
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "teacher_user_id")
    private Integer teacher_user_id;

    // 用户编号（关联 user 表，非主键）
    @Basic
    @Column(name = "user_id")
    private Integer userId;

    // 教师姓名
    @Basic
    private String teachers_name;

    // 教师工号
    @Basic
    private String teachers_work_number;

    // 教师手机
    @Basic
    private String teachers_mobile_phone;

    // 教师资质
    @Basic
    private String teacher_qualification;

    // 审核状态
    @Basic
    private String examine_state;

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
