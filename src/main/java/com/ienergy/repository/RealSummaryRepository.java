package com.ienergy.repository;

import com.ienergy.entity.RealSummary;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RealSummaryRepository extends JpaRepository<RealSummary, String> {
    // 大屏汇总数据通常只有最新的几条，这里简单继承即可
}