package com.example.back.entity;

import lombok.Data;

@Data
public class Job {
    private Long id;
    private String title;
    private String type;
    private String salary;
    private String workTime;
    private String location;
    private String description;
    private Integer status;
    private String createdAt;
}
