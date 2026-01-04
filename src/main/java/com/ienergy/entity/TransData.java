package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "trans_data")
public class TransData {
    @Id
    @Column(name = "t_data_id")
    private String tDataId;
    @Column(name = "trans_id")
    private String transId;
    @Column(name = "rec_time")
    @Temporal(TemporalType.TIMESTAMP)
    private Date recTime;
    @Column(name = "load_rate")
    private BigDecimal loadRate;
    @Column(name = "temp_winding")
    private BigDecimal tempWinding;
    @Column(name = "temp_core")
    private BigDecimal tempCore;
    @Column(name = "temp_env")
    private BigDecimal tempEnv;
    @Column(name = "humidity")
    private BigDecimal humidity;
    @Column(name = "status")
    private String status;

    public String getTDataId() { return tDataId; }
    public void setTDataId(String tDataId) { this.tDataId = tDataId; }
    public String getTransId() { return transId; }
    public void setTransId(String transId) { this.transId = transId; }
    public Date getRecTime() { return recTime; }
    public void setRecTime(Date recTime) { this.recTime = recTime; }
    public BigDecimal getLoadRate() { return loadRate; }
    public void setLoadRate(BigDecimal loadRate) { this.loadRate = loadRate; }
    public BigDecimal getTempWinding() { return tempWinding; }
    public void setTempWinding(BigDecimal tempWinding) { this.tempWinding = tempWinding; }
    public BigDecimal getTempCore() { return tempCore; }
    public void setTempCore(BigDecimal tempCore) { this.tempCore = tempCore; }
    public BigDecimal getTempEnv() { return tempEnv; }
    public void setTempEnv(BigDecimal tempEnv) { this.tempEnv = tempEnv; }
    public BigDecimal getHumidity() { return humidity; }
    public void setHumidity(BigDecimal humidity) { this.humidity = humidity; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}