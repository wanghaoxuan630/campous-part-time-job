package com.example.back.entity;

import lombok.Data;

@Data
public class JobApplication {
    private Long id;
    private Long jobId;
    private Long studentId;
    private String applyTime;
    private String status;   // PENDING / ACCEPTED / REJECTED
    private String remark;
}