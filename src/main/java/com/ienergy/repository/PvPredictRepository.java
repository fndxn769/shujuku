package com.ienergy.repository;

import com.ienergy.entity.PvPredict;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface PvPredictRepository extends JpaRepository<PvPredict, String> {
    // 查询预测偏差较大的记录 (偏差 > 15%)
    @Query(value = "SELECT * FROM pv_predict WHERE ABS(pred_val - real_val) / NULLIF(real_val,0) > 0.15", nativeQuery = true)
    List<PvPredict> findHighDeviationRecords();
}