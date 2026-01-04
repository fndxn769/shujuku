package com.ienergy.service;

import com.ienergy.entity.WorkOrder;
import com.ienergy.entity.Alarm;
import com.ienergy.repository.WorkOrderRepository;
import com.ienergy.repository.AlarmRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class MaintService {

    @Autowired
    private WorkOrderRepository workOrderRepo;
    
    @Autowired
    private AlarmRepository alarmRepo;

    // ==========================================
    // 业务1: 获取我的待办工单
    // ==========================================
    public List<WorkOrder> getMyPendingOrders(String staffId) {
        // 调用 Repository 查询 staffId 且 finishTime 为空的记录
        return workOrderRepo.findByStaffIdAndFinishTimeIsNull(staffId);
    }

    // ==========================================
    // 业务2: 完成工单
    // 【关键修改】去掉了 attachmentPath 参数，与 Controller 保持一致
    // ==========================================
    public void completeOrder(String orderId, String result) {
        // 1. 根据 ID 查找工单，防止空指针
        WorkOrder order = workOrderRepo.findById(orderId).orElse(null);
        
        if (order != null) {
            // 2. 更新工单信息
            order.setResult(result);
            order.setFinishTime(new Date()); // 设置当前时间为完成时间
            order.setCheckStatus("待复查");  // 状态流转
            
            // 由于 Controller 没传附件，这里暂时设为默认值或 null，避免报错
            order.setAttachment("无附件"); 
            
            workOrderRepo.save(order);
            
            // 3. 联动更新关联的告警状态
            if(order.getAlarmId() != null) {
                Alarm alarm = alarmRepo.findById(order.getAlarmId()).orElse(null);
                if (alarm != null) {
                    // 工单提交后，告警状态变为"处理中"（等待管理员复查关闭）
                    alarm.setStatus("处理中");
                    alarmRepo.save(alarm);
                }
            }
        }
    }
}