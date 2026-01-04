package com.ienergy.repository;

import com.ienergy.entity.Alarm;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface AlarmRepository extends JpaRepository<Alarm, String> {

    // 1. 统计特定状态的告警总数 (例如："未处理")
    long countByStatus(String status);
    List<Alarm> findByStatus(String status);
    // 2. 统计特定等级且特定状态的告警数 (例如："高" 且 "未处理")
    long countByLevelAndStatus(String level, String status);

    // 3. 查询最新的 5 条告警记录，按时间倒序排列 (用于在页面表格中展示)
    List<Alarm> findTop5ByOrderByOccurTimeDesc();
    
    long countByLevel(String level);
    
    // 4. (可选) 查询所有未处理的告警，用于展示列表
    List<Alarm> findTop5ByLevelAndStatusOrderByOccurTimeDesc(String level, String status);
    
    
    List<Alarm> findByLevelAndStatusOrderByOccurTimeDesc(String level, String status);

    List<Alarm> findByLevelOrderByOccurTimeDesc(String level);
    
    
    
    

}