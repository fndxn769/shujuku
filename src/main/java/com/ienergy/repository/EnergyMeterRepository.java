package com.ienergy.repository;

import com.ienergy.entity.EnergyMeter;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface EnergyMeterRepository extends JpaRepository<EnergyMeter, String> {
    // 根据厂区ID查询设备
    List<EnergyMeter> findByZoneId(String zoneId);
}