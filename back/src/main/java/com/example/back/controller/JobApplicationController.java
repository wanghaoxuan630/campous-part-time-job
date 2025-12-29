package com.example.back.controller;

import com.example.back.common.R;
import com.example.back.entity.JobApplication;
import com.example.back.service.JobApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/applications")
public class JobApplicationController {

    @Autowired
    private JobApplicationService jobApplicationService;

    // 报名兼职
    @PostMapping("/apply")
    public R<?> apply(@RequestParam Long jobId, @RequestParam Long studentId) {
        try {
            jobApplicationService.apply(jobId, studentId);
            return R.ok();
        } catch (Exception e) {
            return R.error(e.getMessage());
        }
    }


    // 查看我的报名记录
    @GetMapping("/my")
    public R<List<JobApplication>> myApplications(@RequestParam Long studentId) {
        return R.ok(jobApplicationService.listMyApplications(studentId));
    }
}