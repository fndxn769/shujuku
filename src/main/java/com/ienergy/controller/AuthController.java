package com.ienergy.controller;

import com.ienergy.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.Collection;

@Controller
public class AuthController {

    // 注入 Service，而不是 Repository
    // Service 里包含了密码加密(BCrypt)和角色白名单检查逻辑
    @Autowired
    private UserService userService;

    // 1. 登录页面
    @GetMapping("/login")
    public String login() {
        return "login";
    }

    // 2. 注册页面
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // 3. 处理注册逻辑 (升级版)
    @PostMapping("/doRegister")
    public String doRegister(@RequestParam String username, 
                             @RequestParam String password, 
                             @RequestParam String role, 
                             Model model) {
        try {
            // 调用 Service 进行注册：
            // 1. 检查用户名是否存在
            // 2. 检查角色是否合法
            // 3. 密码 BCrypt 加密
            userService.registerUser(username, password, role);
            
            // 注册成功，跳回登录页并提示成功
            return "redirect:/login?registerSuccess";
            
        } catch (Exception e) {
            // 注册失败（如用户名已存在），跳回注册页并显示错误
            return "redirect:/register?error=" + e.getMessage();
        }
    }

    // 4. 登录成功后的分发控制台 (对应 SecurityConfig 中的 defaultSuccessUrl)
    // 注意：我们将路径统一改为 /loginSuccess 以匹配 SecurityConfig
 // ... 前面的代码不变 ...

    @GetMapping("/loginSuccess")
    public String loginSuccess() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        Collection<? extends GrantedAuthority> authorities = auth.getAuthorities();
        String role = authorities.isEmpty() ? "" : authorities.iterator().next().getAuthority();
        if (role.startsWith("ROLE_")) {
            role = role.substring(5);
        }

        // 根据角色跳转到对应的 URL (注意：这里不是直接返回jsp名字，而是跳转到URL)
        switch (role) {
            case "ADMIN":
                return "redirect:/admin/dashboard";       // 对应 dashboard_admin.jsp
            case "MAINT":
                return "redirect:/maint/dashboard";       // 对应 dashboard_maint.jsp
            case "ENERGY_MGR":
                return "redirect:/energy/dashboard";      // 对应 dashboard_energy.jsp
            case "AUDITOR":
                return "redirect:/analyst/dashboard";     // 对应 dashboard_analyst.jsp
            case "ZONE_MGR":
                return "redirect:/boss/dashboard";        // 对应 dashboard_boss.jsp
            case "WORK_ORDER_MGR":
            	return "redirect:/work-order-mgr/dashboard";
            case "USER":
            	return "redirect:/user/dashboard";
            default:
                return "redirect:/home";
        }
    }
}