package com.ienergy.entity;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "control_log")
public class ControlLog {
    @Id
    @Column(name = "log_id")
    private String logId;

    @Column(name = "oper_type")
    private String operType;

    @Column(name = "target_device")
    private String targetDevice;

    @Column(name = "command_val")
    private String commandVal;

    @Column(name = "oper_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date operTime;

    @Column(name = "operator")
    private String operator;

    @Column(name = "status")
    private String status;

    // Getters and Setters (省略，请务必生成)
    public String getLogId() { return logId; }
    public void setLogId(String logId) { this.logId = logId; }
    public String getOperType() { return operType; }
    public void setOperType(String operType) { this.operType = operType; }
    public String getTargetDevice() { return targetDevice; }
    public void setTargetDevice(String targetDevice) { this.targetDevice = targetDevice; }
    public String getCommandVal() { return commandVal; }
    public void setCommandVal(String commandVal) { this.commandVal = commandVal; }
    public Date getOperTime() { return operTime; }
    public void setOperTime(Date operTime) { this.operTime = operTime; }
    public String getOperator() { return operator; }
    public void setOperator(String operator) { this.operator = operator; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}