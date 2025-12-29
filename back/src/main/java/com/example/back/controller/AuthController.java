package com.example.back.controller;

import com.example.back.dto.RegisterDTO;
import com.example.back.dto.LoginDTO;
import com.example.back.dto.LoginResp;
import com.example.back.common.R;

import com.example.back.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private StudentService studentService;

    @PostMapping("/register")
    public R<?> register(@RequestBody RegisterDTO dto) {
        studentService.register(dto);
        return R.ok();
    }

    @PostMapping("/login")
    public R<LoginResp> login(@RequestBody LoginDTO dto) {
        return R.ok(studentService.login(dto));
    }
}
