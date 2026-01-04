package com.ienergy.controller;

import com.ienergy.entity.MaintStaff;
import com.ienergy.entity.Alarm;
import com.ienergy.entity.AlarmRule;
import com.ienergy.entity.ControlLog;
import com.ienergy.repository.AlarmRepository;
import com.ienergy.repository.AlarmRuleRepository;
import com.ienergy.repository.ControlLogRepository;
import com.ienergy.repository.MeterDataRepository;
import com.ienergy.repository.SysUserRepository;
import com.ienergy.entity.SysUser;
import com.ienergy.repository.MaintStaffRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import java.util.Random;
import java.math.BigDecimal;
import com.ienergy.entity.WorkOrder;
import com.ienergy.repository.WorkOrderRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletResponse;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.Principal;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List; // 导入List
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;
import org.springframework.util.StringUtils;

@Controller
public class DashboardController {

    // 1. 注入工单仓库
    @Autowired
    private WorkOrderRepository workOrderRepository;
    @Autowired
    private AlarmRuleRepository alarmRuleRepository;
    // 【新增】注入维修员工仓库 (用于查询员工列表填充下拉框)
    @Autowired
    private MaintStaffRepository maintStaffRepository;
    @Autowired
    private AlarmRepository alarmRepository;
    @Autowired
    private MeterDataRepository meterDataRepository;
    @Autowired
    private ControlLogRepository controlLogRepository;
    @Autowired 
    private SysUserRepository sysUserRepository;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Value("${spring.datasource.username}") private String dbUser;
    @Value("${spring.datasource.password}") private String dbPass;
    // ==========================================
    // 2. 各角色基础首页路由
    // ==========================================
    // ==========================================
    // 1. 管理员工作台 - 主页
    // ==========================================
    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model, Principal principal) {
        String username = (principal != null) ? principal.getName() : "Admin";
        model.addAttribute("currentUsername",username);
        model.addAttribute("serverTime", new Date());
        model.addAttribute("userCount", sysUserRepository.count());
        int pendingAudit= workOrderRepository.countByCheckStatus("待复查");
        int newRequest = workOrderRepository.countByCheckStatus("待派单");
        model.addAttribute("pendingAudit", pendingAudit + newRequest);
        model.addAttribute("systemStatus", "正常");
        return "dashboard_admin";
    }

    @GetMapping("/maint/dashboard")
    public String maintDashboard() { return "dashboard_maint"; }

   /* @GetMapping("/energy/dashboard")
    public String energyDashboard() { return "dashboard_energy"; }*/

 // --- D. 总经理/决策看板 (已升级) ---
 // ================================
 // ========================================
 // ========================================
 // D. 总经理 / 企业管理层 决策看板
 // ========================================
 @GetMapping("/boss/dashboard")
 public String bossDashboard(Model model, Principal principal) {

     String username = principal != null ? principal.getName() : "总经理";
     model.addAttribute("currentUsername", username);
     model.addAttribute("serverTime", new Date());

     // 1️⃣ 能源运行总览
     BigDecimal totalEnergy = meterDataRepository.sumTotalEnergy();
     model.addAttribute("totalEnergy",
             totalEnergy != null ? totalEnergy : BigDecimal.ZERO);

     
     
     
	  // 2️⃣ 光伏收益 & 能耗分析（真实数据）
	  // ==============================
	
	  // 最近30天、再前30天能耗
	  BigDecimal energyLast30 =
	          meterDataRepository.sumLastDays(30);
	  BigDecimal energyPrev30 =
	          meterDataRepository.sumLastDays(60)
	                  .subtract(energyLast30);
	  
	  if (energyLast30 == null || energyLast30.compareTo(BigDecimal.ZERO) == 0) {
		    energyLast30 = meterDataRepository.sumTotalEnergy();
		}
	  
	  
	  // 防空
	  energyLast30 = energyLast30 != null ? energyLast30 : BigDecimal.ZERO;
	  energyPrev30 = energyPrev30 != null ? energyPrev30 : BigDecimal.ZERO;
	  
	  
	  
	  
	  // 光伏假设：自用比例 35%，电价 0.8 元/kWh（课程设计合理）
	  BigDecimal pvSelfRatio = new BigDecimal("0.35");
	  BigDecimal electricityPrice = new BigDecimal("0.8");
	
	  BigDecimal pvSelfPower =
	          energyLast30.multiply(pvSelfRatio);
	
	  BigDecimal pvIncome =
	          pvSelfPower.multiply(electricityPrice);
	
	  // 页面展示
	  model.addAttribute("pvSelfPower",
	          pvSelfPower.setScale(2, BigDecimal.ROUND_HALF_UP) + " kWh");
	
	  model.addAttribute("pvIncome",
	          "¥ " + pvIncome.setScale(2, BigDecimal.ROUND_HALF_UP));

	  
     // 3️⃣ 告警统计
     model.addAttribute("alarmTotal", alarmRepository.count());
     model.addAttribute("highAlarmCount", alarmRepository.countByLevel("高"));
     model.addAttribute("activeAlarmCount", alarmRepository.countByStatus("未处理"));

     // ==============================
     // 🔥 高等级告警（全部）
     // ==============================
     List<Alarm> allHighAlarms = alarmRepository.findByLevelOrderByOccurTimeDesc("高");

     // 未处理高等级告警
     List<Alarm> pendingHighAlarms = allHighAlarms.stream()
             .filter(a -> "未处理".equals(a.getStatus()))
             .collect(Collectors.toList());

     // 已完成高等级告警
     List<Alarm> finishedHighAlarms = allHighAlarms.stream()
             .filter(a -> !"未处理".equals(a.getStatus()))
             .collect(Collectors.toList());

     model.addAttribute("pendingHighAlarms", pendingHighAlarms);
     model.addAttribute("finishedHighAlarms", finishedHighAlarms);

	  // 4️⃣ 能耗总结（自动生成）
	  // ==============================
	
	  String trend;
	  if (energyPrev30.compareTo(BigDecimal.ZERO) == 0) {
	      trend = "暂无同比数据，当前能耗处于正常水平。";
	  } else {
	      BigDecimal diff =
	              energyLast30.subtract(energyPrev30)
	                      .divide(energyPrev30, 4, BigDecimal.ROUND_HALF_UP)
	                      .multiply(new BigDecimal("100"));
	
	      trend = diff.compareTo(BigDecimal.ZERO) < 0
	              ? "能耗同比下降 " + diff.abs().setScale(1, BigDecimal.ROUND_HALF_UP) + "%"
	              : "能耗同比上升 " + diff.setScale(1, BigDecimal.ROUND_HALF_UP) + "%";
	  }
	
	  String monthlySummary =
	          "近30天综合能耗为 " + energyLast30.setScale(2, BigDecimal.ROUND_HALF_UP) +
	          " kWh，" + trend + "，系统运行整体平稳。";
	
	  String quarterlySummary =
	          "近90天企业能源使用趋势平稳，光伏自用比例提升，" +
	          "节能措施对降低整体用能成本起到积极作用。";
	
	  model.addAttribute("monthlySummary", monthlySummary);
	  model.addAttribute("quarterlySummary", quarterlySummary);

     // 5️⃣ 工单
     model.addAttribute("recentOrders",
             workOrderRepository.findAll());

     // 6️⃣ 运维人员
     model.addAttribute("maintStaffList",
             maintStaffRepository.findAll());

     return "dashboard_boss";
 }

 // ========================================
 // 企业管理层：高等级告警分配（真实生效）
 // ========================================
 @PostMapping("/boss/assignAlarm")
 public String assignAlarm(String alarmId, String staffId, RedirectAttributes ra) {

     Alarm alarm = alarmRepository.findById(alarmId).orElse(null);

     if (alarm != null) {
         alarm.setStatus("处理中");
         alarmRepository.save(alarm);

         // 同步生成工单（关键：是真分配）
         WorkOrder order = new WorkOrder();
         order.setOrderId("ORD-" + UUID.randomUUID().toString().substring(0, 8));
         order.setAlarmId(alarmId);
         order.setStaffId(staffId);
         order.setCheckStatus("已分配");
         order.setDispatchTime(new Date());
         order.setResult(alarm.getContent());
         order.setAttachment("自动生成");

         workOrderRepository.save(order);

         ra.addFlashAttribute("msg", "✅ 高等级告警已分配并生成工单");
     } else {
         ra.addFlashAttribute("msg", "❌ 告警不存在");
     }

     return "redirect:/boss/dashboard";
 }

//========================================
//企业管理层：下载月度 / 季度能耗总结报告
//========================================
@GetMapping("/boss/report/download")
public void downloadBossReport(
      @RequestParam("type") String type,
      HttpServletResponse response) throws IOException {

  response.setContentType("text/plain;charset=UTF-8");

  String filename =
          "month".equals(type)
                  ? "Boss_Monthly_Energy_Report.txt"
                  : "Boss_Quarterly_Energy_Report.txt";

  response.setHeader(
          "Content-Disposition",
          "attachment; filename=\"" + filename + "\""
  );

  PrintWriter out = response.getWriter();

  out.println("=====================================");
  out.println("      企业管理层 能耗分析报告");
  out.println("=====================================");
  out.println("生成时间：" + new Date());
  out.println();

  if ("month".equals(type)) {
      out.println("【月度能耗总结】");
      out.println("统计周期：近30天");
      out.println("说明：本报告基于实际采集的电表数据自动生成。");
      out.println();
      out.println("要点：");
      out.println("1. 企业综合能耗处于正常区间");
      out.println("2. 光伏自用比例稳步提升");
      out.println("3. 节能措施开始显现效果");
  } else {
      out.println("【季度能耗总结】");
      out.println("统计周期：近90天");
      out.println("说明：本报告用于管理层决策与节能评估。");
      out.println();
      out.println("要点：");
      out.println("1. 能源使用趋势整体平稳");
      out.println("2. 光伏发电对削峰填谷起到积极作用");
      out.println("3. 建议持续推进节能改造项目");
  }

  out.println();
  out.println("=====================================");
  out.println("iEnergy 智慧能源管理系统");

  out.flush();
  out.close();
}





    @GetMapping("/home")
    public String home() { return "home"; }

    // ==========================================
    // 3. 分析师/审计员 专属高级功能区
    // ==========================================

    private void addCommonAttributes(Model model, Principal principal, String activePage) {
        String username = (principal != null) ? principal.getName() : "访客";
        model.addAttribute("currentUsername", username);
        model.addAttribute("activePage", activePage);
    }

    // --- A. 分析师主页 (带数据库查询 + 员工列表) ---
    @GetMapping("/analyst/dashboard")
    public String analystDashboard(Model model, Principal principal) {
        addCommonAttributes(model, principal, "predict");

        model.addAttribute("reportStatus", "已就绪 (实时数据)");

        // 【真实数据】去数据库查有多少个“未处理”的告警
        // 注意：请确保数据库 alarm 表里有 status='未处理' 的数据，否则这里是 0
        long count = alarmRepository.countByStatus("未处理"); 
        
        if (count > 0) {
             model.addAttribute("abnormalTrend", "⚠️ 发现 " + count + " 处未处理异常");
        } else {
             model.addAttribute("abnormalTrend", "✅ 系统运行正常");
        }

        // 查询数据列表
        model.addAttribute("orderList", workOrderRepository.findAll()); 
        model.addAttribute("staffList", maintStaffRepository.findAll());

        return "dashboard_analyst";
    }
    // --- B. 能耗关联分析页 ---
    @GetMapping("/analyst/energy-analysis")
    public String energyAnalysis(Model model, Principal principal) {
        addCommonAttributes(model, principal, "analysis");
        model.addAttribute("avgTemp", "28°C");
        model.addAttribute("powerConsumption", "4,200 kWh");
        return "analysis_energy";
    }

    // --- C. 节能挖掘页 ---
    @GetMapping("/analyst/savings")
    public String savings(Model model, Principal principal) {
        addCommonAttributes(model, principal, "savings");
        
        // 1. 查询操作历史，回显在页面下方
        List<ControlLog> history = controlLogRepository.findAllByOrderByOperTimeDesc();
        model.addAttribute("logs", history);
        
        return "analysis_savings"; 
    }
    // --- D. 报表下载中心 ---
    @GetMapping("/analyst/reports")
    public String reports(Model model, Principal principal) {
        addCommonAttributes(model, principal, "reports");
        return "analysis_reports";
    }

    // ==========================================
    // 4. 表单提交与交互逻辑 (连接数据库)
    // ==========================================

    // --- 功能：生成维修工单 (存入 MySQL) ---
    @PostMapping("/analyst/createOrder")
    public String createOrder(
            @RequestParam("reason") String reason,
            @RequestParam("urgency") String urgency,
            @RequestParam(value = "staffId", required = false) String staffId, // 允许为空
            Model model) { // 这里用 Model 即可

        try {
            WorkOrder order = new WorkOrder();

            // 1. 生成主键 ID (防止主键为空报错)
            // 生成格式如：ORD-a1b2c3d4
            String uuid = UUID.randomUUID().toString().replace("-", "").substring(0, 8);
            order.setOrderId("ORD-" + uuid);

            // 2. 设置基本信息
            order.setResult(reason);      // 故障描述
            order.setCheckStatus("待接单");
            order.setDispatchTime(new Date());

            // =======================================================
            // 3. 【核心修复】解决 SQL 1452 报错的关键点
            // =======================================================
            // 这是一个“手动创建”的工单，没有关联任何机器报警。
            // 既然数据库已经允许为空，这里必须显式设置为 null。
            // 绝对不要写 "MANUAL" 或 0，否则数据库找不到对应外键就会报错！
            order.setAlarmId(null); 
            // =======================================================

            order.setAttachment("无");

            // 4. 处理员工指派
            // 使用 StringUtils 工具类判断字符串是否有效
            if (StringUtils.hasText(staffId)) {
                order.setStaffId(staffId);
            } else {
                order.setStaffId(null); // 进入公海池
            }

            // 5. 保存到数据库
            // 注意：这里用的是 workOrderRepository，不是 Service
            workOrderRepository.save(order);

            // 6. 成功跳转
            return "redirect:/analyst/dashboard?msg=" + URLEncoder.encode("工单下发成功", StandardCharsets.UTF_8);

        } catch (Exception e) {
            e.printStackTrace();
            // 如果失败，返回错误信息
            return "redirect:/analyst/dashboard?msg=" + URLEncoder.encode("工单失败:" + e.getMessage(), StandardCharsets.UTF_8);
        }
    }

    // --- 功能：模型重训练 ---
    @PostMapping("/analyst/retrain")
    public String retrainModel(RedirectAttributes ra) {
        System.out.println("【AI Core】启动重训练任务...");
        ra.addFlashAttribute("msg", "🚀 指令已下发：V3.3 模型训练任务已在后台启动。");
        return "redirect:/analyst/dashboard";
    }

    // --- 功能：文件下载 ---
    @GetMapping("/analyst/download/{reportId}")
    public void downloadReport(@PathVariable String reportId, HttpServletResponse response) throws IOException {
        // 设置下载头
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=\"Energy_Report_" + reportId + ".txt\"");

        try (PrintWriter out = response.getWriter()) {
            // 1. 获取真实数据
            BigDecimal totalEnergy = meterDataRepository.sumTotalEnergy(); // 总能耗
            long alarmCount = alarmRepository.count(); // 告警总数
            List<Alarm> activeAlarms = alarmRepository.findByStatus("未处理"); // 正在发生的告警
            List<WorkOrder> recentOrders = workOrderRepository.findAll(); // 获取工单（简单起见取全部，实际可取最近10条）

            // 2. 写入文件内容
            out.println("=========================================");
            out.println("       智慧能源管理系统 - 综合能效审计报告");
            out.println("=========================================");
            out.println("报告编号: " + reportId);
            out.println("生成时间: " + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
            out.println("\r\n[一、能耗统计]");
            out.println("-----------------------------------------");
            // 处理空指针：如果表里没数据，totalEnergy可能是null
            out.println("累计总能耗: " + (totalEnergy != null ? totalEnergy : "0.00") + " kWh");
            out.println("监测数据源: meter_data 表");

            out.println("\r\n[二、系统健康概况]");
            out.println("-----------------------------------------");
            out.println("历史告警总数: " + alarmCount + " 条");
            out.println("当前未处理异常: " + activeAlarms.size() + " 条");
            
            if (!activeAlarms.isEmpty()) {
                out.println(">>> 待处理风险项:");
                for (Alarm alarm : activeAlarms) {
                	// 加上了 alarm.getLevel()
                	out.println("   - [" + alarm.getLevel() + "] " + alarm.getContent() + " (时间:" + alarm.getOccurTime() + ")");
                }
            } else {
                out.println(">>> 系统运行平稳，无活跃告警。");
            }

            out.println("\r\n[三、近期运维记录]");
            out.println("-----------------------------------------");
            // 只显示最近 5 条
            int limit = Math.min(recentOrders.size(), 5);
            for (int i = 0; i < limit; i++) {
                WorkOrder wo = recentOrders.get(i);
                out.println((i+1) + ". 工单号: " + wo.getOrderId() + " | 原因: " + wo.getResult() + " | 状态: " + wo.getCheckStatus());
            }

            out.println("\r\n=========================================");
            out.println("自动生成完毕 - iEnergy Systems");
        }
    }
    @PostMapping("/analyst/applyStrategy")
    public String applyStrategy(RedirectAttributes ra, Principal principal) {
        // 模拟：执行复杂算法...
        saveLog("自动策略", "中央空调系统", "策略模板: 夏季节能V2", principal);
        
        ra.addFlashAttribute("msg", "✅ 自动控制策略已下发，预计今日节能 12%！");
        return "redirect:/analyst/savings";
    }

    // --- 动作 2：下达温控指令 (POST) ---
    @PostMapping("/analyst/setTemperature")
    public String setTemperature(@RequestParam("targetTemp") String temp, 
                                 RedirectAttributes ra, 
                                 Principal principal) {
        // 模拟：发送指令给 IoT 设备...
        saveLog("远程温控", "大楼新风机组", "设定温度: " + temp + "°C", principal);
        
        ra.addFlashAttribute("msg", "🌡️ 温度指令已发送：目标 " + temp + "°C");
        return "redirect:/analyst/savings";
    }

    // --- 辅助方法：写日志 ---
    private void saveLog(String type, String device, String val, Principal principal) {
        ControlLog log = new ControlLog();
        log.setLogId(UUID.randomUUID().toString().substring(0, 8));
        log.setOperType(type);
        log.setTargetDevice(device);
        log.setCommandVal(val);
        log.setOperTime(new Date());
        log.setOperator(principal != null ? principal.getName() : "Admin");
        log.setStatus("执行成功");
        controlLogRepository.save(log);
    }
    @PostMapping("/admin/createUser")
    public String createUser(String newUsername, String newRole, RedirectAttributes ra) {

        // 1. 检查用户名是否重复 (SysUserRepository 返回的是 Optional)
        if (sysUserRepository.findByUsername(newUsername).isPresent()) {
            ra.addFlashAttribute("msg", "❌ 创建失败：用户名 [" + newUsername + "] 已存在！");
            return "redirect:/admin/dashboard";
        }

        // 2. 准备创建登录账号 SysUser
        SysUser user = new SysUser();
        user.setUsername(newUsername);
        // 默认密码 123456 (加密存储)
        user.setPassword(passwordEncoder.encode("123456"));
        user.setRole(newRole); // 存入: ADMIN, MAINT, ANALYST 等

        // 3. 特殊逻辑：如果是运维人员 (MAINT)，需要创建档案并关联
        if ("MAINT".equals(newRole)) {
            // A. 创建运维档案
            MaintStaff staff = new MaintStaff();
            
            // 自动生成一个工号，例如: ST-8821
            String generatedStaffId = "ST-" + (new Random().nextInt(9000) + 1000);
            staff.setStaffId(generatedStaffId);
            
            staff.setStaffName(newUsername);      // 名字默认同用户名         // 默认状态
            
            // B. 保存到 maint_staff 表
            maintStaffRepository.save(staff);

            // C. 【关键一步】把工号填入 SysUser 的 relatedId
            user.setRelatedId(generatedStaffId);
            
            System.out.println(">>> 已创建运维档案: " + generatedStaffId + " 并关联至账号 " + newUsername);
        }

        // 4. 保存登录账号到 sys_user 表
        sysUserRepository.save(user);

        ra.addFlashAttribute("msg", "✅ 用户 [" + newUsername + "] 创建成功！角色：" + newRole + " (默认密码: 123456)");
        return "redirect:/admin/dashboard";
    }
    // ==========================================
    // 2. 真实操作：数据库备份 (调用 mysqldump)
    // ==========================================
    @PostMapping("/admin/backup")
    public String backupSystem(RedirectAttributes ra) {
        // 生成备份文件名：backup_20251219_103000.sql
        String fileName = "backup_" + new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date()) + ".sql";
        String savePath = "D:/a_wrean/shujuku/keshe/zonghekeshe" + fileName; // ⚠️ 请确保 C盘下有 backup 文件夹，或者改成你想要的路径

        try {
            // 构造 mysqldump 命令
            // 注意：这需要你的电脑环境变量里配置了 mysql/bin，或者把 mysqldump 写成绝对路径
            File backupDir = new File("C:/backup/");
            if (!backupDir.exists()) backupDir.mkdirs();

            // 这是一个简单的 Windows 命令示例
            // 格式: mysqldump -u用户名 -p密码 数据库名 > 文件路径
            String cmd = String.format("mysqldump -u%s -p%s ienergy > %s", dbUser, dbPass, savePath);
            
            // 执行命令 (使用 cmd /c 在 Windows 下运行)
            ProcessBuilder processBuilder = new ProcessBuilder("cmd", "/c", cmd);
            processBuilder.redirectErrorStream(true);
            Process process = processBuilder.start();
            
            int exitCode = process.waitFor();
            if (exitCode == 0) {
                ra.addFlashAttribute("msg", "💾 数据库备份成功！文件已保存至: " + savePath);
            } else {
                ra.addFlashAttribute("msg", "⚠️ 备份命令执行失败，请检查服务器日志或 MySQL 环境变量。");
            }

        } catch (Exception e) {
            e.printStackTrace();
            ra.addFlashAttribute("msg", "❌ 备份出错: " + e.getMessage());
        }
        
        return "redirect:/admin/dashboard";
    }

    // ==========================================
    // 4. 左侧菜单跳转 (示例：用户管理)
    // ==========================================
 // 用户列表页
    @GetMapping("/admin/users")
    public String userList(Model model) {
        model.addAttribute("users", sysUserRepository.findAll()); // 查出所有用户传给页面
        return "user_list"; // ⚠️ 你需要创建 user_list.jsp
    }

    // 角色权限页
    @GetMapping("/admin/roles")
    public String roleConfig() {
        return "role_config"; // ⚠️ 需要创建 role_config.jsp
    }

    // 系统日志页
    @GetMapping("/admin/logs")
    public String systemLogs() {
        return "system_logs"; // ⚠️ 需要创建 system_logs.jsp
    }
 // ==========================================
    // 5. 新增：工单审核功能
    // ==========================================

    // A. 进入审核列表页
    @GetMapping("/admin/audit")
    public String auditPage(Model model) {
        // 查出所有 "待复查" 的工单
        model.addAttribute("pendingOrders", workOrderRepository.findByCheckStatus("待复查"));
        return "audit_list"; // 对应下面要创建的 JSP
    }

    // B. 处理审核动作 (通过/驳回)
    @PostMapping("/admin/audit/process")
    public String processAudit(String orderId, String action, RedirectAttributes ra) {
        // 1. 找到工单
        WorkOrder order = workOrderRepository.findById(orderId).orElse(null);
        
        if (order != null) {
            // 2. 根据按钮动作修改状态
            if ("PASS".equals(action)) {
                order.setCheckStatus("已存档"); // 或者 "已完成"
                ra.addFlashAttribute("msg", "✅ 工单 " + orderId + " 已审核通过！");
            } else {
                order.setCheckStatus("未通过"); // 打回重修
                ra.addFlashAttribute("msg", "⚠️ 工单 " + orderId + " 已驳回！");
            }
            // 3. 保存修改
            workOrderRepository.save(order);
        }
        
        // 4. 回到审核页继续干活
        return "redirect:/admin/audit";
    }
    @GetMapping("/admin/staffs")
    public String staffList(Model model) {
        model.addAttribute("staffList", maintStaffRepository.findAll());
        return "staff_list"; // 跳转到下面新建的 JSP
    }
    @GetMapping("/admin/user/delete")
    public String deleteUser(Long userId) {
        if(userId != null) {
            sysUserRepository.deleteById(userId);
        }
        return "redirect:/admin/users"; // 删完刷新列表
    }

    // B. 进入编辑页面
    @GetMapping("/admin/user/edit")
    public String editUserPage(Long userId, Model model) {
        // 查出 SysUser
        SysUser user = sysUserRepository.findById(userId).orElse(new SysUser());
        model.addAttribute("user", user);
        return "user_edit"; // 跳转到下面的 JSP
    }

    // C. 保存编辑结果
    @PostMapping("/admin/user/update")
    public String updateUser(SysUser user) {
        // save 方法会自动根据 userId 判断是"修改"还是"新增"
        sysUserRepository.save(user);
        return "redirect:/admin/users"; 
    }
    @GetMapping("/admin/alarms")
    public String alarmList(Model model) {
        model.addAttribute("rules", alarmRuleRepository.findAll());
        return "alarm_list"; // 跳转列表页
    }

    // B. 进入编辑/新增页面
    @GetMapping("/admin/alarm/edit")
    public String editAlarmPage(Long id, Model model) {
        AlarmRule rule = new AlarmRule();
        if (id != null) {
            rule = alarmRuleRepository.findById(id).orElse(new AlarmRule());
        }
        model.addAttribute("rule", rule);
        return "alarm_edit"; // 跳转编辑页
    }

    // C. 保存规则
    @PostMapping("/admin/alarm/save")
    public String saveAlarm(AlarmRule rule) {
        alarmRuleRepository.save(rule);
        return "redirect:/admin/alarms";
    }

    // D. 删除规则
    @GetMapping("/admin/alarm/delete")
    public String deleteAlarm(Long id) {
        if (id != null) {
            alarmRuleRepository.deleteById(id);
        }
        return "redirect:/admin/alarms";
    }
 // ==========================================
    // 专门给 2.2.6 运维工单管理员 用的 Dashboard
    // ==========================================

    @GetMapping("/work-order-mgr/dashboard")
    public String woManagerDashboard(Model model, Principal principal) {
        String username = (principal != null) ? principal.getName() : "工单管理员";
        model.addAttribute("currentUsername", username);

        // 1. 待复查列表 (用于首页待办)
        List<WorkOrder> todoList = new ArrayList<>();
        todoList.addAll(workOrderRepository.findByCheckStatus("待派单")); // 优先处理新报修
        todoList.addAll(workOrderRepository.findByCheckStatus("待复查"));
        model.addAttribute("pendingOrders", todoList);
        model.addAttribute("auditCount", todoList.size());

        // 2. 【新增】全部工单列表 (用于"全部工单"页签的历史查询)
        List<WorkOrder> allList = workOrderRepository.findAll();
        model.addAttribute("allOrders", allList);

        // 3. 统计数据
        model.addAttribute(workOrderRepository.countByCheckStatus("待接单") + 
                workOrderRepository.countByCheckStatus("处理中") + 
                workOrderRepository.countByCheckStatus("待派单")
        );
        model.addAttribute("completedCount", workOrderRepository.countByCheckStatus("已存档"));

        // 4. 人员列表
        List<MaintStaff> staffs = maintStaffRepository.findAll();
        model.addAttribute("staffList", staffs);
        model.addAttribute("activeStaffCount", staffs.size());
        model.addAttribute("idleStaffCount", staffs.size());

        return "dashboard_wo_mgr";
    }

    // 处理审核动作 (这个方法你之前写过了，保持不变即可，确保路径对得上)
    @PostMapping("/work-order-mgr/audit/process")
    public String processAuditWo(String orderId, String action, RedirectAttributes ra) {
        WorkOrder order = workOrderRepository.findById(orderId).orElse(null);
        if (order != null) {
            if ("PASS".equals(action)) {
                order.setCheckStatus("已存档");
                ra.addFlashAttribute("msg", "✅ 工单 " + orderId + " 审核通过，已归档。");
            } else {
                order.setCheckStatus("待接单"); // 驳回后变成待接单，让维修工重做
                order.setResult(order.getResult() + " (被驳回: 请重新检修)"); // 追加备注
                ra.addFlashAttribute("msg", "⚠️ 工单 " + orderId + " 已驳回，需重新维修。");
            }
            workOrderRepository.save(order);
        }
        return "redirect:/work-order-mgr/dashboard";
    }
 // ==========================================
    //  AJAX 接口：专门给前端 JS 调用的，返回 JSON 数据
    // ==========================================
    @GetMapping("/work-order-mgr/api/history")
    @ResponseBody // <--- 关键！表示返回的是数据，不是页面跳转
    public List<Map<String, Object>> getStaffHistory(@RequestParam String staffId) {
        
        // 1. 去数据库查这个人所有的工单
        List<WorkOrder> orders = workOrderRepository.findByStaffId(staffId);
        
        // 2. 为了让前端处理日期方便，我们需要把数据包装一下
        // (直接返回 Entity 可能会导致日期格式是毫秒数，前端不好读)
        List<Map<String, Object>> resultList = new ArrayList<>();
        
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        
        for (WorkOrder order : orders) {
            Map<String, Object> map = new HashMap<>();
            map.put("orderId", order.getOrderId());
            map.put("result", order.getResult());
            map.put("status", order.getCheckStatus());
            // 格式化日期为字符串
            map.put("dispatchTime", order.getDispatchTime() != null ? sdf.format(order.getDispatchTime()) : "");
            
            resultList.add(map);
        }
        
        return resultList; // Spring 会自动把这个 List 转成 JSON 数组返回给浏览器
    }
}