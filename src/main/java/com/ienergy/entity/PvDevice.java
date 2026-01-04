package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "pv_device")
public class PvDevice {
    @Id
    @Column(name = "pv_id")
    private String pvId;
    @Column(name = "point_id")
    private String pointId;
    @Column(name = "run_date")
    @Temporal(TemporalType.TIMESTAMP)
    private Date runDate;
    @Column(name = "capacity")
    private BigDecimal capacity;
    @Column(name = "protocol")
    private String protocol;
    @Column(name = "calib_cycle")
    private Integer calibCycle;
    @Column(name = "status")
    private String status;
    @Column(name = "pv_type")
    private String pvType;

    public String getPvId() { return pvId; }
    public void setPvId(String pvId) { this.pvId = pvId; }
    public String getPointId() { return pointId; }
    public void setPointId(String pointId) { this.pointId = pointId; }
    public Date getRunDate() { return runDate; }
    public void setRunDate(Date runDate) { this.runDate = runDate; }
    public BigDecimal getCapacity() { return capacity; }
    public void setCapacity(BigDecimal capacity) { this.capacity = capacity; }
    public String getProtocol() { return protocol; }
    public void setProtocol(String protocol) { this.protocol = protocol; }
    public Integer getCalibCycle() { return calibCycle; }
    public void setCalibCycle(Integer calibCycle) { this.calibCycle = calibCycle; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getPvType() { return pvType; }
    public void setPvType(String pvType) { this.pvType = pvType; }
}