package com.example.back.service;

import com.example.back.entity.Job;

import java.util.List;

public interface JobService {

    List<Job> listAll();

    List<Job> listByType(String type);

    Job getById(Long id);
}
