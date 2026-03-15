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
 * 中医典籍：(ClassNameicsOfTraditionalChineseMedicine)表实体类
 *
 */
@TableName("`class_nameics_of_traditional_chinese_medicine`")
@Data
@EqualsAndHashCode(callSuper = false)
public class ClassNameicsOfTraditionalChineseMedicine implements Serializable {

    // ClassNameicsOfTraditionalChineseMedicine编号
    @TableId(value = "class_nameics_of_traditional_chinese_medicine_id", type = IdType.AUTO)
    private Integer class_nameics_of_traditional_chinese_medicine_id;

    // 典籍名称
    @TableField(value = "`name_of_class_nameics`")
    private String name_of_class_nameics;
    // 典籍分类
    @TableField(value = "`class_nameification_of_class_nameical_books`")
    private String class_nameification_of_class_nameical_books;
    // 封面图片
    @TableField(value = "`cover_image`")
    private String cover_image;
    // 典籍附件
    @TableField(value = "`annexes_of_class_nameical_books`")
    private String annexes_of_class_nameical_books;
    // 典籍作者
    @TableField(value = "`book_author`")
    private String book_author;
    // 成书年代
    @TableField(value = "`book_age`")
    private String book_age;
    // 主要内容
    @TableField(value = "`main_contents`")
    private String main_contents;
    // 学术价值
    @TableField(value = "`academic_value`")
    private String academic_value;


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
