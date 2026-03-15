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
 * 中医类型：(TypeOfTraditionalChineseMedicine)表实体类
 *
 */
@TableName("`type_of_traditional_chinese_medicine`")
@Data
@EqualsAndHashCode(callSuper = false)
public class TypeOfTraditionalChineseMedicine implements Serializable {

    // TypeOfTraditionalChineseMedicine编号
    @TableId(value = "type_of_traditional_chinese_medicine_id", type = IdType.AUTO)
    private Integer type_of_traditional_chinese_medicine_id;

    // 中医类型
    @TableField(value = "`type_of_traditional_chinese_medicine`")
    private String type_of_traditional_chinese_medicine;




















	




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
