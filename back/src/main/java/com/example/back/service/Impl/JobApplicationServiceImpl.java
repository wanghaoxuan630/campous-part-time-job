package com.example.back.service.Impl;

import com.example.back.entity.JobApplication;
import com.example.back.mapper.JobApplicationMapper;
import com.example.back.service.JobApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class JobApplicationServiceImpl implements JobApplicationService {

    @Autowired
    private JobApplicationMapper jobApplicationMapper;

    @Override
    public void apply(Long jobId, Long studentId) {

        // 检查是否已报名
        JobApplication exist = jobApplicationMapper.findOne(jobId, studentId);
        if (exist != null) {
            throw new RuntimeException("你已经报名过该兼职了");
        }

        JobApplication application = new JobApplication();
        application.setJobId(jobId);
        application.setStudentId(studentId);
        application.setStatus("PENDING");
        application.setRemark("等待审核");

        jobApplicationMapper.insert(application);
    }

    @Override
    public List<JobApplication> listMyApplications(Long studentId) {
        return jobApplicationMapper.findByStudentId(studentId);
    }
}