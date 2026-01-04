package com.ienergy.repository;

import com.ienergy.entity.Equipment;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface EquipmentRepository extends JpaRepository<Equipment, String> {

    // 1. 根据设备名称模糊查询 (管理页面常用)
    List<Equipment> findByEquipNameContaining(String name);

    // 2. 查询保修期小于指定年限的设备 (之前在运维业务中可能用到)
    List<Equipment> findByWarrantyLessThan(Integer years);
}