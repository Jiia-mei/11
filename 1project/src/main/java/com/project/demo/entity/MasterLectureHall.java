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
 * 名师讲堂：(MasterLectureHall)表实体类
 *
 */
@TableName("`master_lecture_hall`")
@Data
@EqualsAndHashCode(callSuper = false)
public class MasterLectureHall implements Serializable {

    // MasterLectureHall编号
    @TableId(value = "master_lecture_hall_id", type = IdType.AUTO)
    private Integer master_lecture_hall_id;

    // 标题名称
    @TableField(value = "`title_name`")
    private String title_name;
    // 讲师姓名
    @TableField(value = "`name_of_instructor`")
    private String name_of_instructor;
    // 封面图片
    @TableField(value = "`cover_image`")
    private String cover_image;
    // 视频内容
    @TableField(value = "`vuser_ideo_content`")
    private String vuser_ideo_content;
    // 发布日期
    @TableField(value = "`release_date`")
    private Timestamp release_date;
    // 讲堂简介
    @TableField(value = "`introduction_of_lecture_hall`")
    private String introduction_of_lecture_hall;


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
