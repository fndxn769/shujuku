package com.ienergy.service;

import com.ienergy.entity.SysUser;
import com.ienergy.repository.SysUserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    @Autowired
    private SysUserRepository userRepository;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        System.out.println("【登录调试】正在查询用户：" + username);

        // 1. 查询数据库
        Optional<SysUser> userOpt = userRepository.findByUsername(username);

        // 2. 如果没找到，直接抛异常
        if (!userOpt.isPresent()) {
            System.out.println("【登录调试】查询结果：用户不存在 -> " + username);
            throw new UsernameNotFoundException("用户名不存在");
        }

        // 3. 取出用户对象
        SysUser sysUser = userOpt.get();
        System.out.println("【登录调试】查询结果：找到用户，数据库存储的角色为：" + sysUser.getRole());

        // 4. 构建 Spring Security 需要的用户对象
        // 注意：.roles() 方法会自动给角色名加上 "ROLE_" 前缀
        // 例如：数据库存 "MAINT" -> 系统内部变成 "ROLE_MAINT" -> 匹配配置中的 hasRole("MAINT")
        return User.builder()
                .username(sysUser.getUsername())
                .password(sysUser.getPassword()) 
                .roles(sysUser.getRole()) 
                .build();
    }
}