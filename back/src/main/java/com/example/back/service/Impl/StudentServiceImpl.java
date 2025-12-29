package com.example.back.service.Impl;

import com.example.back.dto.LoginDTO;
import com.example.back.dto.LoginResp;
import com.example.back.dto.RegisterDTO;
import com.example.back.entity.Student;
import com.example.back.mapper.StudentMapper;
import com.example.back.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Service
public class StudentServiceImpl implements StudentService {

    @Autowired
    private StudentMapper studentMapper;

    @Override
    public void register(RegisterDTO dto) {
        // 检查学号是否已注册
        Student exist = studentMapper.findByStudentNo(dto.getStudentNo());
        if (exist != null) {
            throw new RuntimeException("该学号已注册");
        }

        // 创建新学生对象
        Student student = new Student();
        student.setStudentNo(dto.getStudentNo());
        student.setName(dto.getName());
        student.setPassword(dto.getPassword()); // 实际项目应加密
        student.setPhone(dto.getPhone());

        // 插入数据库
        studentMapper.insert(student);
    }

    @Override
    public LoginResp login(LoginDTO dto) {
        // 根据学号查询学生
        Student student = studentMapper.findByStudentNo(dto.getStudentNo());

        if (student == null || !student.getPassword().equals(dto.getPassword())) {
            throw new RuntimeException("账号或密码错误");
        }

        // 构造登录响应
        LoginResp resp = new LoginResp();
        resp.setStudentId(student.getId());               // 数据库自增 ID
        resp.setStudentNo(student.getStudentNo());        // ✅ 返回真正的学号
        resp.setName(student.getName());
        resp.setToken(UUID.randomUUID().toString());      // 模拟 token

        return resp;
    }
}
