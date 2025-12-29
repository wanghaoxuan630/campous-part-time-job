package com.example.back.service;

import com.example.back.entity.Resume;

public interface ResumeService {
    Resume findByStudentId(Long studentId);
    void saveOrUpdate(Long studentId, String content);
}
