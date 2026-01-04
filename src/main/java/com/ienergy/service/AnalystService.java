package com.ienergy.service;

import com.ienergy.entity.PvPredict;
import com.ienergy.repository.PvPredictRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class AnalystService {

    @Autowired
    private PvPredictRepository pvPredictRepo;

    // 业务1：获取预测偏差过大的记录，用于优化模型
    public List<PvPredict> getHighDeviationRecords() {
        return pvPredictRepo.findHighDeviationRecords();
    }
}