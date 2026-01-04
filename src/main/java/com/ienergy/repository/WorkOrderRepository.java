package com.ienergy.repository;

import com.ienergy.entity.WorkOrder;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface WorkOrderRepository extends JpaRepository<WorkOrder, String> {
    
    // 原有的方法保留
    List<WorkOrder> findByStaffIdAndFinishTimeIsNull(String staffId);

    // 【新增】查询所有工单，按派发时间倒序排列 (用于分析师主页展示)
    List<WorkOrder> findAllByOrderByDispatchTimeDesc();
    List<WorkOrder> findByCheckStatus(String checkStatus);
    int countByCheckStatus(String checkStatus);
 // 根据运维人员工号查询所有工单
    List<WorkOrder> findByStaffId(String staffId);
    List<WorkOrder> findByResultContaining(String keyword);
}