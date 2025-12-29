package com.example.back.controller;

import com.example.back.common.R;
import com.example.back.entity.Job;
import com.example.back.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/jobs")
public class JobController {

    @Autowired
    private JobService jobService;

    // 获取全部兼职
    @GetMapping
    public R<List<Job>> listAll() {
        return R.ok(jobService.listAll());
    }


    // 按类型筛选
    @GetMapping("/type")
    public R<List<Job>> listByType(@RequestParam String type) {
        return R.ok(jobService.listByType(type));
    }

    // 查看兼职详情
    @GetMapping("/{id}")
    public R<Job> getById(@PathVariable Long id) {
        Job job = jobService.getById(id);
        if (job == null || job.getStatus() != 1) {
            System.out.println("返回结果：" + R.error("兼职不存在或已下架"));

        }
        return R.ok(job);
    }

}
