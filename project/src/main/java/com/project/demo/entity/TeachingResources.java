package com.project.demo.entity;

import java.sql.Timestamp;
import java.io.Serializable;
import lombok.*;
import javax.persistence.*;


/**
 * 教学资源：(TeachingResources)表实体类
 */
@Setter
@Getter
@Entity(name = "TeachingResources")
public class TeachingResources implements Serializable {

    // 教学资源ID
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "teaching_resources_id")
    private Integer teaching_resources_id;

    // 章节ID
    @Basic
    private Integer chapter_id;

    // 课程ID
    @Basic
    private Integer course_information_id;

    // 资源标题
    @Basic
    private String resource_title;

    // 资源类型：video/document/image/audio
    @Basic
    private String resource_type;

    // 资源文件路径
    @Basic
    private String resource_file;

    // 资源描述
    @Basic
    private String resource_description;

    // 资源排序
    @Basic
    private Integer resource_order;

    // 视频时长（秒）
    @Basic
    private Integer duration;

    // 文件大小（字节）
    @Basic
    private Long file_size;

    // 点击数
    @Basic
    private Integer hits;

    // 教师用户ID
    @Basic
    private Integer teacher_user_id;

    // 教师姓名
    @Basic
    private String teacher_name;

    // 状态：draft/published/archived
    @Basic
    private String status;

    // 是否公开：0=仅教师可见，1=学生可见
    @Basic
    private Integer is_public;

    // 访问级别：all/enrolled/teacher
    @Basic
    private String access_level;

    // 创建时间
    @Basic
    private Timestamp create_time;

    // 更新时间
    @Basic
    private Timestamp update_time;
}
