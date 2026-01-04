package com.ienergy.entity;

import javax.persistence.*;

@Entity
@Table(name = "alarm_rule")
public class AlarmRule {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String ruleName;   // 规则名称 (例如：电压过高告警)
    private String metric;     // 监控指标 (例如：Voltage, Temperature)
    private String operator;   // 运算符 (>, <, =)
    private Double threshold;  // 阈值 (例如：240.0)
    private String receiver;   // 接收人 (例如：管理员)

    // Getter & Setter
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getRuleName() { return ruleName; }
    public void setRuleName(String ruleName) { this.ruleName = ruleName; }
    public String getMetric() { return metric; }
    public void setMetric(String metric) { this.metric = metric; }
    public String getOperator() { return operator; }
    public void setOperator(String operator) { this.operator = operator; }
    public Double getThreshold() { return threshold; }
    public void setThreshold(Double threshold) { this.threshold = threshold; }
    public String getReceiver() { return receiver; }
    public void setReceiver(String receiver) { this.receiver = receiver; }
}