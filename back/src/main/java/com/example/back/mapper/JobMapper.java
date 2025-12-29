package com.example.back.mapper;

import com.example.back.entity.Job;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface JobMapper {

    List<Job> findAll();

    List<Job> findByType(@Param("type") String type);

    Job findById(@Param("id") Long id);
}
