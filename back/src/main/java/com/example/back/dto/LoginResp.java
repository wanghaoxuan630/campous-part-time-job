package com.example.back.dto;

import lombok.Data;

@Data
public class LoginResp {
    private Long studentId;     // 数据库自增 ID
    private String studentNo;   // ⭐ 新增：真正的学号
    private String name;
    private String token;
}
