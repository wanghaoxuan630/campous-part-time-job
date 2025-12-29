package com.example.back.entity;

import lombok.Data;

import java.util.Date;

@Data
public class Resume {
    private Long id;
    private Long studentId;
    private String content;
    private Date updateTime;
}
