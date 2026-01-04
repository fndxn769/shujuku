package com.ienergy.controller;

import java.security.Principal;
import java.util.Date;
import java.util.List;
import java.util.UUID;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ienergy.entity.Alarm;
import com.ienergy.entity.Equipment;
import com.ienergy.entity.FactoryZone; // 记得导入这个
import com.ienergy.entity.WorkOrder;
import com.ienergy.repository.AlarmRepository;
import com.ienergy.repository.EquipmentRepository;
import com.ienergy.repository.FactoryZoneRepository;
import com.ienergy.repository.WorkOrderRepository;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private WorkOrderRepository workOrderRepository;
    @Autowired
    private AlarmRepository alarmRepository;
    @Autowired
    private EquipmentRepository equipmentRepository; // 建议改名 repository 统一风格
    @Autowired
    private FactoryZoneRepository factoryZoneRepository;

    // 1. 报修主页
    @GetMapping("/dashboard")
    public String userDashboard(Principal principal, Model model) {
        String username = principal.getName();
        
        // 1.1 查询历史工单
        model.addAttribute("myRequests", workOrderRepository.findAll());
        model.addAttribute("currentUser", username);
        
        // 1.2 查询所有设备 (用于设备下拉框)
        List<Equipment> equipList = equipmentRepository.findAll(); 
        model.addAttribute("equipList", equipList);
        
        // 1.3 【新增】查询所有区域 (用于位置下拉框)
        List<FactoryZone> zoneList = factoryZoneRepository.findAll();
        model.addAttribute("zoneList", zoneList);

        return "dashboard_user";
    }

    // 2. 提交报修单
    @PostMapping("/submit")
    @Transactional 
    public String submitRequest(
            @RequestParam("location") String location,     // 接收位置下拉框的值
            @RequestParam("description") String description, 
            // 【新增】接收设备ID，required=false表示用户可以不选
            @RequestParam(value = "equipId", required = false) String equipId,
            Principal principal) {
        
        // 准备创建工单
        WorkOrder newOrder = new WorkOrder();
        newOrder.setOrderId(UUID.randomUUID().toString()); // 生成工单ID
        newOrder.setDispatchTime(new Date());
        newOrder.setCheckStatus("待派单");
        newOrder.setStaffId(null);
        
        // 把故障描述和位置拼接到 result 字段中，方便查看
        String fullDescription = "【用户报修】" + description + " (位置: " + location + ")";
        newOrder.setResult(fullDescription);

        // --- 核心修改逻辑 ---
        
        // 情况 A: 用户选了具体的设备 (且 ID 不为空)
        if (equipId != null && !equipId.isEmpty()) {
            
            Alarm alarm = new Alarm();
            alarm.setAlarmId(UUID.randomUUID().toString());
            
            // 【关键】使用用户选的真实 ID，这样数据库外键检查才会通过！
            alarm.setEquipId(equipId); 
            
            alarm.setType("用户报修");
            alarm.setLevel("一般"); // 或者根据你的页面逻辑设为 "紧急"
            alarm.setContent(fullDescription);
            alarm.setOccurTime(new Date());
            alarm.setStatus("未处理");
            
            alarmRepository.save(alarm); // 保存告警
            
            // 将告警 ID 关联到工单
            newOrder.setAlarmId(alarm.getAlarmId());
            
        } else {
            // 情况 B: 用户没选设备 (只是纯粹的区域报修)
            // 不创建 Alarm 记录，避免 "Cannot add or update child row" 报错
            // 因为数据库要求 Alarm 必须有合法的 Equipment ID
            newOrder.setAlarmId(null); 
        }

        // 最后保存工单
        workOrderRepository.save(newOrder); 

        return "redirect:/user/dashboard?success=true";
    }
}