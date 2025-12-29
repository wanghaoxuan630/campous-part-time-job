package com.example.back.service.Impl;

import com.example.back.entity.Resume;
import com.example.back.mapper.ResumeMapper;
import com.example.back.service.ResumeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ResumeServiceImpl implements ResumeService {

    @Autowired
    private ResumeMapper resumeMapper;

    @Override
    public Resume findByStudentId(Long studentId) {
        return resumeMapper.findByStudentId(studentId);
    }

    @Override
    public void saveOrUpdate(Long studentId, String content) {
        Resume existing = resumeMapper.findByStudentId(studentId);
        if (existing == null) {
            Resume resume = new Resume();
            resume.setStudentId(studentId);
            resume.setContent(content);
            resumeMapper.insert(resume);
        } else {
            existing.setContent(content);
            resumeMapper.update(existing);
        }
    }
}
