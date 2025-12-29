package com.example.back.mapper;

import com.example.back.entity.JobApplication;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface JobApplicationMapper {

    int insert(JobApplication application);

    List<JobApplication> findByStudentId(@Param("studentId") Long studentId);

    JobApplication findOne(@Param("jobId") Long jobId, @Param("studentId") Long studentId);
}