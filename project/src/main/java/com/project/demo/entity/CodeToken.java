package com.project.demo.entity;


import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.Setter;

import javax.persistence.*;
import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 邮箱验证码(CodeToken)表实体类
 */
@Setter
@Getter
@Entity
@Data
@EqualsAndHashCode(callSuper = false)
public class CodeToken implements Serializable {

    private static final long serialVersionUID = 913269304437207534L;

    /**
     * 邮箱验证码ID
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "code_token_id")
    private Integer code_token_id;

    /**
     * 临时访问牌
     */
    @Basic
    @Column(name = "token")
    private String token;

    /**
     * 验证码
     */
    @Basic
    @Column(name = "code")
    private String code;

    /**
     * 失效时间
     */
    @Basic
    @Column(name = "expire_time")
    private Timestamp expire_time;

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
