package com.ienergy.repository;

import com.ienergy.entity.MeterData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.math.BigDecimal;
import java.util.List;

public interface MeterDataRepository extends JpaRepository<MeterData, String> {

    // 查询数据质量
    List<MeterData> findByQuality(String quality);

    // 总能耗（你原来就有）
    @Query(value = "SELECT IFNULL(SUM(value),0) FROM meter_data", nativeQuery = true)
    BigDecimal sumTotalEnergy();

    // ==============================
    // ✅ 新增：最近 N 天能耗（真实数据）
    // ==============================
    @Query(
        value =
        "SELECT IFNULL(SUM(value),0) FROM meter_data " +
        "WHERE rec_time >= DATE_SUB(NOW(), INTERVAL ?1 DAY)",
        nativeQuery = true
    )
    BigDecimal sumLastDays(int days);
}
