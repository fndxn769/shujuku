package com.ienergy.service;

import com.ienergy.repository.AlarmRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class BossService {
    
    @Autowired private AlarmRepository alarmRepo;

    // 业务1: 获取重大告警数
    public long getCriticalAlarmsCount() {
        return alarmRepo.countByLevelAndStatus("高", "未处理");
    }

    // 业务2: 获取光伏收益 (此处为演示)
    public String getPvRevenue() {
        return "¥ 12,500"; 
    }
}