package com.ienergy.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.DelegatingPasswordEncoder;
import org.springframework.security.crypto.password.NoOpPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.HashMap;
import java.util.Map;

@SuppressWarnings("deprecation")
@Configuration
@EnableWebSecurity
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    @Bean
    public PasswordEncoder passwordEncoder() {
        Map<String, PasswordEncoder> encoderMap = new HashMap<>();
        encoderMap.put("noop", NoOpPasswordEncoder.getInstance());
        encoderMap.put("bcrypt", new BCryptPasswordEncoder());

        DelegatingPasswordEncoder delegatingEncoder = new DelegatingPasswordEncoder("bcrypt", encoderMap);
        delegatingEncoder.setDefaultPasswordEncoderForMatches(new BCryptPasswordEncoder());
        return delegatingEncoder;
    }

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http
            .csrf().disable() 
            .authorizeRequests()
                // 放行静态资源和注册登录
                .antMatchers("/register", "/doRegister", "/css/**", "/js/**", "/images/**", "/login").permitAll()

                // ====================================================
                // 3. 修正后的角色权限配置 (与 Controller/JSP 对应)
                // ====================================================
                
                // ADMIN -> dashboard_admin.jsp系统管理员
                .antMatchers("/admin/**").hasRole("ADMIN")

                // MAINT -> dashboard_maint.jsp运维工程师
                .antMatchers("/staff/**","/maint/**").hasAnyRole("MAINT", "ADMIN")

                // ENERGY_MGR -> dashboard_energy.jsp能源管理员
                .antMatchers("/energy/**").hasAnyRole("ENERGY_MGR", "ADMIN")

                // 【修正 1】AUDITOR -> dashboard_analyst.jsp (路径改为 /analyst/**)数据分析师
                .antMatchers("/analyst/**").hasAnyRole("AUDITOR", "ADMIN")

                // 【修正 2】ZONE_MGR -> dashboard_boss.jsp (路径改为 /boss/**)企业管理层
                .antMatchers("/boss/**").hasAnyRole("ZONE_MGR", "ADMIN")
                //运维工单管理员
                .antMatchers("/work-order-mgr/**").hasAnyRole("WORK_ORDER_MGR", "ADMIN")
                //普通员工
                .antMatchers("/user/**").hasAnyRole("USER", "ADMIN")
                // 公共区域
                .antMatchers("/index","/home/**").authenticated()
                .anyRequest().authenticated()
                
            .and()
            .formLogin()
                .loginPage("/login")
                .loginProcessingUrl("/doLogin")
                .defaultSuccessUrl("/loginSuccess", true) // 登录成功去分发
                .failureUrl("/login?error")
                .permitAll()
            .and()
            .logout()
                .logoutUrl("/logout")
                .logoutSuccessUrl("/login?logout")
                .permitAll();
    }
}