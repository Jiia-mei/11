package com.project.demo.entity;

import com.alibaba.fastjson.annotation.JSONField;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 在线学习：(OnlineLearning)表实体类
 *
 */
@TableName("`online_learning`")
@Data
@EqualsAndHashCode(callSuper = false)
public class OnlineLearning implements Serializable {

    // OnlineLearning编号
    @TableId(value = "online_learning_id", type = IdType.AUTO)
    private Integer online_learning_id;

    // 课程名称
    @TableField(value = "`course_name`")
    private String course_name;
    // 课程类型
    @TableField(value = "`course_type`")
    private String course_type;
    // 封面图片
    @TableField(value = "`cover_image`")
    private String cover_image;
    // 发布日期
    @TableField(value = "`release_date`")
    private Timestamp release_date;
    // 课程介绍
    @TableField(value = "`course_introduction`")
    private String course_introduction;


    // 点赞数
    @TableField(value = "praise_len")
    private Integer praise_len;

    // 收藏数
    @TableField(value = "collect_len")
    private Integer collect_len;

    // 评论数
    @TableField(value = "comment_len")
    private Integer comment_len;
















	




    // 创建用户
    @TableField(value = "create_by")
    private Integer create_by;
    
	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
