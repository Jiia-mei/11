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
 * 传承活动：(InheritanceActivities)表实体类
 *
 */
@TableName("`inheritance_activities`")
@Data
@EqualsAndHashCode(callSuper = false)
public class InheritanceActivities implements Serializable {

    // InheritanceActivities编号
    @TableId(value = "inheritance_activities_id", type = IdType.AUTO)
    private Integer inheritance_activities_id;

    // 活动名称
    @TableField(value = "`activity_name`")
    private String activity_name;
    // 活动类型
    @TableField(value = "`activity_type`")
    private String activity_type;
    // 封面图片
    @TableField(value = "`cover_image`")
    private String cover_image;
    // 活动时间
    @TableField(value = "`activity_time`")
    private String activity_time;
    // 活动地点
    @TableField(value = "`activity_location`")
    private String activity_location;
    // 活动介绍
    @TableField(value = "`activity_introduction`")
    private String activity_introduction;


    // 点赞数
    @TableField(value = "praise_len")
    private Integer praise_len;

    // 收藏数
    @TableField(value = "collect_len")
    private Integer collect_len;

    // 评论数
    @TableField(value = "comment_len")
    private Integer comment_len;















		// 报名限制次数
	@TableField(value = "enrollment_information_limit_times")
	private String enrollment_information_limit_times;
	
	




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
