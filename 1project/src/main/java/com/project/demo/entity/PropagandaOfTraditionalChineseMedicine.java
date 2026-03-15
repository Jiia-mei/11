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
 * 中医宣传：(PropagandaOfTraditionalChineseMedicine)表实体类
 *
 */
@TableName("`propaganda_of_traditional_chinese_medicine`")
@Data
@EqualsAndHashCode(callSuper = false)
public class PropagandaOfTraditionalChineseMedicine implements Serializable {

    // PropagandaOfTraditionalChineseMedicine编号
    @TableId(value = "propaganda_of_traditional_chinese_medicine_id", type = IdType.AUTO)
    private Integer propaganda_of_traditional_chinese_medicine_id;

    // 标题名称
    @TableField(value = "`title_name`")
    private String title_name;
    // 中医类型
    @TableField(value = "`type_of_traditional_chinese_medicine`")
    private String type_of_traditional_chinese_medicine;
    // 封面图片
    @TableField(value = "`cover_image`")
    private String cover_image;
    // 宣传视频
    @TableField(value = "`promotional_vuser_ideo`")
    private String promotional_vuser_ideo;
    // 发布日期
    @TableField(value = "`release_date`")
    private Timestamp release_date;
    // 主要内容
    @TableField(value = "`main_contents`")
    private String main_contents;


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
