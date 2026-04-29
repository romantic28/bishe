package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 进度：(Progress)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "Progress")
public class Progress implements Serializable {

    // Progress编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "progress_id")
    private Integer progress_id;

    // 用户id
    @Basic
    private String user_id;
    // 标题
    @Basic
    private String title;
    // 来源表
    @Basic
    private String source_table;
    // 来源字段
    @Basic
    private String source_field;
    // 来源id
    @Basic
    private String source_id;






















    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
