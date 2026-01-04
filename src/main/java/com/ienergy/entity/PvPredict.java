package com.ienergy.entity;
import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;

@Entity
@Table(name = "pv_predict")
public class PvPredict {
    @Id
    @Column(name = "pred_id")
    private String predId;
    @Column(name = "point_id")
    private String pointId;
    @Column(name = "pred_date")
    @Temporal(TemporalType.DATE)
    private Date predDate;
    @Column(name = "period")
    private String period;
    @Column(name = "pred_val")
    private BigDecimal predVal;
    @Column(name = "real_val")
    private BigDecimal realVal;
    @Column(name = "version")
    private String version;

    public String getPredId() { return predId; }
    public void setPredId(String predId) { this.predId = predId; }
    public String getPointId() { return pointId; }
    public void setPointId(String pointId) { this.pointId = pointId; }
    public Date getPredDate() { return predDate; }
    public void setPredDate(Date predDate) { this.predDate = predDate; }
    public String getPeriod() { return period; }
    public void setPeriod(String period) { this.period = period; }
    public BigDecimal getPredVal() { return predVal; }
    public void setPredVal(BigDecimal predVal) { this.predVal = predVal; }
    public BigDecimal getRealVal() { return realVal; }
    public void setRealVal(BigDecimal realVal) { this.realVal = realVal; }
    public String getVersion() { return version; }
    public void setVersion(String version) { this.version = version; }
}