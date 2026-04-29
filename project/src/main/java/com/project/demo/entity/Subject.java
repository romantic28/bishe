package com.project.demo.entity;


import lombok.Getter;
import lombok.Setter;

import javax.persistence.*;
import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 科目
 */
@Setter
@Getter
@Entity
public class Subject implements Serializable {

    private static final long serialVersionUID = -89845695959527153L;

    /**
     * 考试id：[0,10000]
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "subject_id")
    private Integer subject_id;

    /**
     * 考试名称：[2,32]
     */
    @Basic
    @Column(name = "name")
    private String name;

    /**
     * 科目描述
     */
    @Basic
    @Column(name = "subject_desc")
    private String subject_desc;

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

