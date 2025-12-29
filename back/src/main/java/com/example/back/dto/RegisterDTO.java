package com.example.back.dto;

import lombok.Data;

@Data
public class RegisterDTO {
    private String studentNo;
    private String name;
    private String password;
    private String phone;
}
