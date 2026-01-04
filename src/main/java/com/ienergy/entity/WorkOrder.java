package com.ienergy.entity;
import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "work_order")
public class WorkOrder {
    @Id
    @Column(name = "order_id")
    private String orderId;
    @Column(name = "alarm_id")
    private String alarmId;
    @Column(name = "staff_id")
    private String staffId;
    @Column(name = "dispatch_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date dispatchTime;
    @Column(name = "response_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date responseTime;
    @Column(name = "finish_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date finishTime;
    @Column(name = "result")
    private String result;
    @Column(name = "check_status")
    private String checkStatus;
    @Column(name = "attachment")
    private String attachment;

    public String getOrderId() { return orderId; }
    public void setOrderId(String orderId) { this.orderId = orderId; }
    public String getAlarmId() { return alarmId; }
    public void setAlarmId(String alarmId) { this.alarmId = alarmId; }
    public String getStaffId() { return staffId; }
    public void setStaffId(String staffId) { this.staffId = staffId; }
    public Date getDispatchTime() { return dispatchTime; }
    public void setDispatchTime(Date dispatchTime) { this.dispatchTime = dispatchTime; }
    public Date getResponseTime() { return responseTime; }
    public void setResponseTime(Date responseTime) { this.responseTime = responseTime; }
    public Date getFinishTime() { return finishTime; }
    public void setFinishTime(Date finishTime) { this.finishTime = finishTime; }
    public String getResult() { return result; }
    public void setResult(String result) { this.result = result; }
    public String getCheckStatus() { return checkStatus; }
    public void setCheckStatus(String checkStatus) { this.checkStatus = checkStatus; }
    public String getAttachment() { return attachment; }
    public void setAttachment(String attachment) { this.attachment = attachment; }
}