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
 * 进度：(Progress)表实体类
 *
 */
@TableName("`progress`")
@Data
@EqualsAndHashCode(callSuper = false)
public class Progress implements Serializable {

    // Progress编号
    @TableId(value = "progress_id", type = IdType.AUTO)
    private Integer progress_id;

    // 用户id
    @TableField(value = "`user_id`")
    private String user_id;
    // 标题
    @TableField(value = "`title`")
    private String title;
    // 来源表
    @TableField(value = "`source_table`")
    private String source_table;
    // 来源字段
    @TableField(value = "`source_field`")
    private String source_field;
    // 来源id
    @TableField(value = "`source_id`")
    private String source_id;























	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
