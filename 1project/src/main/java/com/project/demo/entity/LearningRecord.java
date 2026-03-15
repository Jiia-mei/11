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
 * 学习记录：(LearningRecord)表实体类
 *
 */
@TableName("`learning_record`")
@Data
@EqualsAndHashCode(callSuper = false)
public class LearningRecord implements Serializable {

    // LearningRecord编号
    @TableId(value = "learning_record_id", type = IdType.AUTO)
    private Integer learning_record_id;

    // 普通用户
    @TableField(value = "`ordinary_user`")
    private Integer ordinary_user;
    // 用户姓名
    @TableField(value = "`user_name`")
    private String user_name;
    // 学习名称
    @TableField(value = "`learning_name`")
    private String learning_name;
    // 学习时长
    @TableField(value = "`learning_duration`")
    private String learning_duration;
    // 学习类型
    @TableField(value = "`types_of_learning`")
    private String types_of_learning;
    // 学习日期
    @TableField(value = "`study_date`")
    private Timestamp study_date;
    // 学习备注
    @TableField(value = "`learning_notes`")
    private String learning_notes;




















	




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
