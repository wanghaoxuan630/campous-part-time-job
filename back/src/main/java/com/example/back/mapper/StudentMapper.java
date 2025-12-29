package com.example.back.mapper;

import com.example.back.entity.Student;
import org.apache.ibatis.annotations.Param;

public interface StudentMapper {
    Student findByStudentNo(@Param("studentNo") String studentNo);
    int insert(Student student);
}
