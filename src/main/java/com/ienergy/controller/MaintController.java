package com.ienergy.controller;

import com.ienergy.entity.Alarm;
import com.ienergy.entity.WorkOrder;
import com.ienergy.repository.AlarmRepository;
import com.ienergy.repository.WorkOrderRepository;
import com.ienergy.service.MaintService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/maint")
public class MaintController {

    @Autowired private MaintService maintService;
    @Autowired private AlarmRepository alarmRepository;
    @Autowired private WorkOrderRepository workOrderRepository;
    @Autowired private com.ienergy.service.DeviceService deviceService;

    // ==========================================
    // 1. 接单逻辑
    // ==========================================
    @PostMapping("/createOrder")
    public String createOrder(@RequestParam String alarmId) {
        Alarm alarm = alarmRepository.findById(alarmId).orElse(null);
        if (alarm != null && "未处理".equals(alarm.getStatus())) {
            alarm.setStatus("处理中");
            alarmRepository.save(alarm);

            WorkOrder order = new WorkOrder();
            order.setOrderId("WO_" + System.currentTimeMillis());
            order.setAlarmId(alarmId);
            order.setStaffId("STF_001"); 
            order.setDispatchTime(new Date());
            workOrderRepository.save(order);
        }
        // 重定向回首页，这里会调用 MainController 里的映射，不会报错了
        return "redirect:/maint/home";
    }

    // ==========================================
    // 2. 完成工单提交
    // ==========================================
    @PostMapping("/complete")
    public String completeOrder(String orderId, String result) {
        maintService.completeOrder(orderId, result);
        // 完成后跳回我的任务列表
        return "redirect:/maint/my-tasks"; 
    }

    // ==========================================
    // 3. 查看我的工单列表
    // ==========================================
    @GetMapping("/my-tasks")
    public String myTasks(Model model) {
        List<WorkOrder> list = maintService.getMyPendingOrders("STF_001");
        model.addAttribute("taskList", list);
        return "my_tasks"; 
    }
 // ==========================================
    // 4. 实时告警监控页面
    // ==========================================
    @GetMapping("/monitor")
    public String monitor(Model model) {
        // 获取所有告警（实际项目中可能需要分页）
        List<Alarm> allAlarms = alarmRepository.findAll();
        model.addAttribute("alarmList", allAlarms);
        return "monitor"; // 需要新建 monitor.jsp
    }

    // ==========================================
    // 5. 设备台账管理页面
    // ==========================================
    @GetMapping("/devices")
    public String devices(@RequestParam(required = false) String zoneId, Model model) {
        
        // 1. 加载下拉框需要的厂区列表
        model.addAttribute("zoneList", deviceService.getAllZones());
        
        // 2. 根据查询条件获取设备列表
        model.addAttribute("deviceList", deviceService.searchMeters(zoneId));
        
        // 3. 回显当前选中的 zoneId (方便前端保持下拉框选中状态)
        model.addAttribute("currentZoneId", zoneId);
        
        return "devices";
    }
    // ==========================================
    // 6. 巡检打卡动作
    // ==========================================
    @PostMapping("/inspection")
    public String inspectionCheckIn() {
        // 这里写打卡逻辑，比如往数据库插入一条 Inspection 记录
        System.out.println("员工 STF_001 完成了今日巡检打卡");
        
        // 打卡成功后，重定向回首页，并带一个参数 success，用来显示提示
        return "redirect:/maint/home?checkin=success";
    }
    // 【已删除】 home() 方法
    // 因为 MainController 中已经存在对 /maint/home 的映射
    // 这里删掉它，就不会报错了。
}