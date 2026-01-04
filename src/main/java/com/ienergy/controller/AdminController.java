package com.ienergy.controller;

import com.ienergy.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired private AdminService adminService;

    // 创建用户
    @PostMapping("/user/create")
    public String createUser(String username, String role, String staffId) {
        adminService.createUser(username, role, staffId);
        return "redirect:/admin/home?success";
    }
}