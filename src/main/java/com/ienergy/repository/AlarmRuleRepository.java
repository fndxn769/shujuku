package com.ienergy.repository;

import com.ienergy.entity.AlarmRule;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AlarmRuleRepository extends JpaRepository<AlarmRule, Long> {
}