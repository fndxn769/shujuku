package com.ienergy.repository;

import com.ienergy.entity.PeakValley;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface PeakValleyRepository extends JpaRepository<PeakValley, String> {
    // 自定义 SQL 查询
    @Query("select p from PeakValley p where p.zoneId = ?1 and p.energyType = ?2 order by p.statDate desc")
    List<PeakValley> findByZoneAndType(String zoneId, String energyType);
}