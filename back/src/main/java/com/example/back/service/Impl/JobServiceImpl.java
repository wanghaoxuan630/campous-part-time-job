package com.example.back.service.Impl;

import com.example.back.entity.Job;
import com.example.back.mapper.JobMapper;
import com.example.back.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class JobServiceImpl implements JobService {

    @Autowired
    private JobMapper jobMapper;

    @Override
    public List<Job> listAll() {
        return jobMapper.findAll();
    }

    @Override
    public List<Job> listByType(String type) {
        return jobMapper.findByType(type);
    }

    @Override
    public Job getById(Long id) {
        return jobMapper.findById(id);
    }
}
