package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 通知发布：(ReleasingNotices)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "ReleasingNotices")
public class ReleasingNotices implements Serializable {

    // ReleasingNotices编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "releasing_notices_id")
    private Integer releasing_notices_id;

    // 通知标题
    @Basic
    private String title;
    // 通知方式
    @Basic
    private String type;
    // 通知内容
    @Basic
    private String content;






















    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
