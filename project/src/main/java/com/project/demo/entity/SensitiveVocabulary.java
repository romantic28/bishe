package com.project.demo.entity;

import lombok.Getter;
import lombok.Setter;

import javax.persistence.*;
import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 敏感词汇：(SensitiveVocabulary)表实体类
 */
@Setter
@Getter
@Entity
public class SensitiveVocabulary implements Serializable {

    private static final long serialVersionUID = -79265503181582181L;

    /**
     * SensitiveVocabulary编号
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "sensitive_vocabulary_id")
    private Integer sensitive_vocabulary_id;

    /**
     * 敏感词汇
     */
    @Basic
    @Column(name = "sensitive_vocabulary")
    private String sensitive_vocabulary;

    /**
     * 更新时间
     */
    @Basic
    @Column(name = "update_time")
    private Timestamp update_time;

    /**
     * 创建时间
     */
    @Basic
    @Column(name = "create_time")
    private Timestamp create_time;

}
