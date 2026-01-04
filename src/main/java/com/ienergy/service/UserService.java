package com.ienergy.service;

import com.ienergy.entity.SysUser; // 注意：检查你的实体类名是 User 还是 SysUser
import com.ienergy.repository.SysUserRepository; // 注意：检查你的 Repository 名字
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Arrays;
import java.util.List;

@Service
public class UserService {

    @Autowired
    private SysUserRepository userRepo; // 注入数据库操作接口

    @Autowired
    private PasswordEncoder passwordEncoder; // 注入密码加密器 (SecurityConfig里配的)

    // 定义允许注册的 6 种角色 (白名单)
    private static final List<String> ALLOWED_ROLES = Arrays.asList(
            "ADMIN",        // 系统管理员
            "ENERGY_MGR",   // 能源主管
            "MAINT",        // 运维工程师
            "ZONE_MGR",     // 厂区负责人
            "AUDITOR",      // 安全审计员
            "WORK_ORDER_MGR",
            "USER"          // 普通员工
    );

    /**
     * 处理用户注册业务
     * @param username 用户名
     * @param password 密码 (明文)
     * @param role     角色代码
     * @throws Exception 如果注册失败抛出异常
     */
    @Transactional
    public void registerUser(String username, String password, String role) throws Exception {

        // 1. 校验角色是否合法
        // 防止有人通过技术手段传一个数据库里没有的角色，比如 "HACKER"
        if (role == null || !ALLOWED_ROLES.contains(role)) {
            throw new Exception("invalidRole"); // 抛出异常：角色非法
        }

        // 2. 校验用户名是否已存在
        // 假设你的 Repository 里有 findByUsername 方法
        if (userRepo.findByUsername(username).isPresent()) {
            throw new Exception("usernameExist"); // 抛出异常：用户名已存在
        }

        // 3. 创建新用户对象
        SysUser user = new SysUser();
        user.setUsername(username);
        
        // 【关键】密码必须加密存储，不能存明文！
        // 使用 BCryptPasswordEncoder (Spring Security 默认)
        user.setPassword(passwordEncoder.encode(password));
        
        user.setRole(role);
        
        // 设置其他默认值 (例如：账号启用、创建时间等)
        // user.setEnabled(true); 
        // user.setCreateTime(new Date());

        // 4. 保存到数据库
        userRepo.save(user);
    }
}