package com.ienergy.repository;

import com.ienergy.entity.ControlLog;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ControlLogRepository extends JpaRepository<ControlLog, String> {
    // 查询最近的操作记录（按时间倒序）
    List<ControlLog> findAllByOrderByOperTimeDesc();
}