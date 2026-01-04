package com.ienergy.repository;

import com.ienergy.entity.MaintStaff;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

// <MaintStaff, String> 表示：操作 MaintStaff 表，主键类型是 String
@Repository
public interface MaintStaffRepository extends JpaRepository<MaintStaff, String> {
    
    // 这里暂时不需要写任何代码
    // JpaRepository 已经自动帮你实现了 findAll(), save(), findById() 等方法

}