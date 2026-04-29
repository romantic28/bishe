package com.project.demo.entity;

import java.sql.Date;
import java.sql.Timestamp;
import com.project.demo.entity.base.BaseEntity;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 通知记录：(MessageInform)表实体类
 *
 */
@Setter
@Getter
@Entity(name = "MessageInform")
public class MessageInform implements Serializable {

    // MessageInform编号
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "message_inform_id")
    private Integer message_inform_id;

    // 通知人ID
    @Basic
    private Double user_id;
    // 标题
    @Basic
    private String title;
    // 状态
    @Basic
    private String state;
    // 分类
    @Basic
    private String type;
    // 内容
    @Basic
    private String content;






















    // 更新时间
    @Basic
    private Timestamp update_time;

    // 创建时间
    @Basic
    private Timestamp create_time;

}
