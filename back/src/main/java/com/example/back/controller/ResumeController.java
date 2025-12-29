package com.example.back.controller;

import com.example.back.common.R;
import com.example.back.entity.Resume;
import com.example.back.service.ResumeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/resume")
public class ResumeController {

    @Autowired
    private ResumeService resumeService;

    @GetMapping("/my")
    public R<Resume> myResume(@RequestParam Long studentId) {
        return R.ok(resumeService.findByStudentId(studentId));
    }

    @PostMapping("/save")
    public R<?> save(@RequestParam Long studentId, @RequestBody Resume resume) {
        resumeService.saveOrUpdate(studentId, resume.getContent());
        return R.ok();
    }
}
