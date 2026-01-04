package com.ienergy.service;

import com.ienergy.entity.*;
import com.ienergy.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class DeviceService {

    @Autowired private EnergyMeterRepository meterRepo;
    @Autowired private EquipmentRepository equipRepo;
    @Autowired private FactoryZoneRepository zoneRepo;

    // 1. 获取所有厂区（给下拉框用）
    public List<FactoryZone> getAllZones() {
        return zoneRepo.findAll();
    }

    // 2. 核心查询：根据 zoneId 查找设备并组装名称
    public List<MeterVo> searchMeters(String zoneId) {
        List<EnergyMeter> meters;
        
        // 如果用户选了厂区，就按厂区查；没选(null或空串)就查所有
        if (zoneId != null && !zoneId.isEmpty()) {
            meters = meterRepo.findByZoneId(zoneId);
        } else {
            meters = meterRepo.findAll();
        }

        // 组装 VO 数据
        List<MeterVo> result = new ArrayList<>();
        for (EnergyMeter m : meters) {
            // 查设备基础信息 (名称、型号、报废状态)
            Equipment e = equipRepo.findById(m.getMeterId()).orElse(new Equipment());
            // 查厂区名称
            FactoryZone z = zoneRepo.findById(m.getZoneId()).orElse(new FactoryZone());
            
            // 拼装成 VO
            result.add(new MeterVo(
                m.getMeterId(),
                e.getEquipName() != null ? e.getEquipName() : "未知设备",
                e.getModel(),
                z.getZoneName() != null ? z.getZoneName() : "未知厂区",
                m.getEnergyType(),
                // 【修复点】这里改用 Equipment 的 scrapStatus，或者直接写死 "正常"
                e.getScrapStatus() != null ? e.getScrapStatus() : "正常"
            ));
        }
        return result;
    }
}