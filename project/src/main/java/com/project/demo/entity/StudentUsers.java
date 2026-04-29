package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 学生用户：(StudentUsers)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "StudentUsers")
public class StudentUsers implements Serializable {

    // StudentUsers编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "student_users_id")
    private Integer student_users_id;

    // 学生姓名
    @Basic
    private String student_name;
    // 学生学号
    @Basic
    private String student_number;
    // 学生手机
    @Basic
    private String student_mobile_phone;














    // 用户编号
    @Id
    @Column(name = "user_id")
    private Integer userId;





							


                                            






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
