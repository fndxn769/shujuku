package com.ienergy.service;

import com.ienergy.entity.SysUser;
import com.ienergy.repository.SysUserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class AdminService {

    @Autowired private SysUserRepository userRepo;

    // 业务1: 创建新用户
    public void createUser(String username, String role, String relatedId) {
        SysUser user = new SysUser();
        user.setUsername(username);
        user.setPassword("{noop}123456"); // 默认密码
        user.setRole(role);
        user.setRelatedId(relatedId);
        // 如果你的 SysUser 实体类里是 Date 类型，用 new Date()；如果是 Timestamp，也兼容
        // user.setCreateTime(new Date()); 
        userRepo.save(user);
    }
}