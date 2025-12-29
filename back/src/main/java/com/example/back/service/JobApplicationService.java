package com.example.back.service;

import com.example.back.entity.JobApplication;

import java.util.List;

public interface JobApplicationService {

    void apply(Long jobId, Long studentId);

    List<JobApplication> listMyApplications(Long studentId);
}