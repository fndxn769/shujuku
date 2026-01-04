package com.ienergy.controller;

import com.ienergy.entity.Alarm;
import com.ienergy.repository.AlarmRepository;
import org.springframework.beans.factory.annotation.Autowired; // 【1. 必须导入这个】
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List; // 【2. 必须是 java.util.List，千万别用 antlr】
import java.text.SimpleDateFormat;
import java.util.Date;

@Controller
public class MainController {

    // 【3. 必须在这里注入 Repository，否则下面会报错】
    @Autowired
    private AlarmRepository alarmRepository;

    // ==========================================
    // 1. 系统管理员 (Admin)
    // ==========================================
    @GetMapping("/admin/home")
    public String adminHome(Model model) {
        setupCommonData(model);
        // 模拟数据
        model.addAttribute("userCount", 125);       
        model.addAttribute("pendingAudit", 8);      
        model.addAttribute("systemStatus", "运行正常"); 
        
        return "dashboard_admin"; 
    }

    // ==========================================
    // 2. 运维人员 (Maintenance Staff) - 【修复核心】
    // ==========================================
    @GetMapping("/maint/home")
    public String maintHome(Model model) {
        setupCommonData(model); 

        // --- 1. 获取真实统计数据 ---
        // 现在 alarmRepository 已经注入，可以正常调用了
        long unhandledCount = alarmRepository.countByStatus("未处理");
        
        // 统计“高”等级且“未处理”的紧急告警
        long highAlerts = alarmRepository.countByLevelAndStatus("高", "未处理");

        // --- 2. 获取真实列表数据 ---
        // List<Alarm> 这里使用了正确的 java.util.List，泛型不会报错了
        List<Alarm> latestAlarms = alarmRepository.findTop5ByOrderByOccurTimeDesc();

        // --- 3. 将数据传递给 JSP ---
        model.addAttribute("myWorkOrders", unhandledCount); 
        model.addAttribute("highAlarms", highAlerts);
        model.addAttribute("latestAlarms", latestAlarms); 
        
        model.addAttribute("todayInspection", "进行中"); 

        return "dashboard_maint";
    }

    // ==========================================
    // 3. 能源管理员 (Energy Manager)
    // ==========================================
    @GetMapping("/energy/home")
    public String energyHome(Model model) {
        setupCommonData(model);
        
        model.addAttribute("totalElec", "54,320 kWh"); 
        model.addAttribute("totalWater", "1,200 t");   
        model.addAttribute("pvIncome", "¥ 4,500");     
        
        return "dashboard_energy"; 
    }

    // ==========================================
    // 4. 数据分析师 (Analyst)
    // ==========================================
    @GetMapping("/analyst/home")
    public String analystHome(Model model) {
        setupCommonData(model);
        
        model.addAttribute("reportStatus", "生成完毕");
        model.addAttribute("abnormalTrend", "发现 2 处异常");
        
        return "dashboard_analyst"; 
    }

    // ==========================================
    // 5. 企业管理层 (Boss)
    // ==========================================
    @GetMapping("/boss/home")
    public String bossHome(Model model) {
        setupCommonData(model);
        
        model.addAttribute("kpiScore", "98.5");     
        model.addAttribute("costSaved", "¥ 12,000"); 
        
        return "dashboard_boss"; 
    }

    // ==========================================
    // 通用方法
    // ==========================================
    private void setupCommonData(Model model) {
        String username = "未知用户";
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        if (principal instanceof UserDetails) {
            username = ((UserDetails) principal).getUsername();
        } else {
            username = principal.toString();
        }
        model.addAttribute("currentUsername", username);

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        model.addAttribute("serverTime", sdf.format(new Date()));
    }
}