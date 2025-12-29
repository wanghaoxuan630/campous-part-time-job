package com.example.back.service;

import com.example.back.dto.LoginDTO;
import com.example.back.dto.LoginResp;
import com.example.back.dto.RegisterDTO;

public interface StudentService {
    void register(RegisterDTO dto);
    LoginResp login(LoginDTO dto);
}
