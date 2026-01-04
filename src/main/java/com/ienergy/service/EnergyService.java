package com.ienergy.service;

import com.ienergy.entity.MeterData;
import com.ienergy.entity.PeakValley;
import com.ienergy.repository.MeterDataRepository;
import com.ienergy.repository.PeakValleyRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class EnergyService {

    @Autowired
    private PeakValleyRepository peakValleyRepo;
    
    @Autowired
    private MeterDataRepository meterDataRepo;

    // 业务1：获取某厂区的月度能耗报表
    public List<PeakValley> getMonthlyReport(String zoneId, String type) {
        return peakValleyRepo.findByZoneAndType(zoneId, type);
    }

    // 业务2：获取需要审核的异常数据（质量为"差"的数据）
    public List<MeterData> getPendingAuditData() {
        return meterDataRepo.findByQuality("差");
    }

    // 业务3：执行审核操作
    public void auditData(String dataId, String newQuality) {
        MeterData data = meterDataRepo.findById(dataId).orElse(null);
        if (data != null) {
            data.setQuality(newQuality);
            data.setVerifyStatus("已核实"); // 更新核实状态
            meterDataRepo.save(data);
        }
    }
}