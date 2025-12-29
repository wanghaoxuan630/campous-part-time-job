package com.example.back.mapper;

import com.example.back.entity.Resume;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface ResumeMapper {
    Resume findByStudentId(@Param("studentId") Long studentId);
    int insert(Resume resume);
    int update(Resume resume);
}
