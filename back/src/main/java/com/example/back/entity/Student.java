package com.example.back.entity;

import lombok.Data;

import java.util.Date;

@Data
public class Student {
    private Long id;

    private String studentNo;
    private String name;
    private String password;
    private String phone;
    private Date createdAt;
}
